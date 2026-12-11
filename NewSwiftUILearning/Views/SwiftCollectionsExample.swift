//
//  SwiftCollectionsExample.swift
//  NewSwiftUILearning
//
//  Created by Endres, John on 12/11/26.
//

import Collections
import SwiftUI

/// Shows how to use the data structures from the Swift Collections package.
///
/// Swift Collections adds data structures that the standard library does not provide.
/// `import Collections` brings in all of them at once. Each can also be imported on its own,
/// such as `DequeModule`, `OrderedCollections`, `HeapModule`, `BitCollections`, and `HashTreeCollections`.
///
/// 1. `Deque` is a double-ended queue with fast insertion and removal at both ends.
/// 2. `OrderedSet` is a set that remembers insertion order and still has fast membership tests.
/// 3. `OrderedDictionary` is a dictionary that remembers the order in which keys were added.
/// 4. `Heap` is a priority queue that always gives back the smallest element first.
/// 5. `BitSet` is a set of non-negative integers stored as one bit per possible member.
/// 6. `BitArray` is an array of `Bool` values stored as one bit per element.
/// 7. `TreeSet` is a set backed by a persistent hash tree, so copies share storage.
/// 8. `TreeDictionary` is the dictionary equivalent of `TreeSet`.
///
/// - Remark: `Array.removeFirst()` and `Array.insert(_:at: 0)` are O(n). `Deque` makes both O(1).
/// - Remark: `Set` and `Dictionary` have an arbitrary, unstable order. The ordered variants keep the
///   order stable, which makes them a good fit for driving a `List` or `ForEach`.
/// - Remark: `BitSet` and `BitArray` use about one eighth of the memory of a `Set<Int>` or `[Bool]` when the
///   values are small and dense. `BitSet` iterates in ascending order and supports fast set algebra.
/// - Remark: Copying a `TreeSet` or `TreeDictionary` is O(1) and mutating a copy only duplicates the
///   parts of the tree that changed. This makes snapshots and undo cheap. Unlike `Set`, `TreeSet` needs
///   no copy of the entire storage when one copy is mutated.
/// - Experiment: Add the same tag twice, then vote for languages in different orders and notice that the
///   dictionary keeps the order in which each language was first voted for.
/// - Experiment: Take a snapshot of the `TreeSet`, add numbers, and compare. Do the same with the
///   `TreeDictionary` and use Restore to roll the votes back.
struct SwiftCollectionsExample: View {
    /// The tickets waiting to be served, with the next one to serve at the front.
    @State private var queue: Deque<Int> = [1, 2, 3]

    /// The number that will be given to the next ticket added to the queue.
    @State private var nextTicket = 4

    /// The tags that have been added, without duplicates, in insertion order.
    @State private var tags: OrderedSet<String> = ["swift", "swiftui"]

    /// The text entered for a new tag.
    @State private var newTag = ""

    /// A message describing the result of the last attempt to add a tag.
    @State private var tagMessage = "Add a tag to see how duplicates are handled."

    /// The votes for each language, in the order the languages were first voted for.
    @State private var votes: OrderedDictionary<String, Int> = [:]

    /// The priority queue of task priorities where a lower number is more urgent.
    @State private var priorities: Heap<Int> = Heap([5, 2, 8])

    /// The priority most recently removed from the heap.
    @State private var lastRemoved: Int?

    /// The seats that are currently taken, identified by their number.
    @State private var seats: BitSet = [1, 4]

    /// The eight flags that can be switched on and off.
    @State private var flags = BitArray(repeating: false, count: 8)

    /// The current set of numbers in the tree set.
    @State private var numbers: TreeSet<Int> = [1, 2, 3]

    /// A copy of `numbers` taken at a point in time, which shares storage with the original.
    @State private var numbersSnapshot: TreeSet<Int> = [1, 2, 3]

    /// The current vote counts in the tree dictionary.
    @State private var treeVotes: TreeDictionary<String, Int> = [:]

    /// A copy of `treeVotes` taken at a point in time, which shares storage with the original.
    @State private var treeVotesSnapshot: TreeDictionary<String, Int> = [:]

    /// The languages that can be voted for.
    private let languages = ["Swift", "Kotlin", "Rust"]

    /// The seat numbers reserved for VIP guests.
    private let vipSeats: BitSet = [0, 1, 2, 3]

    /// The number of flags that are switched on.
    private var flagsOn: Int {
        let enabled = flags.filter { flag in
            flag
        }

        return enabled.count
    }

    /// The tree dictionary votes sorted by language, since a `TreeDictionary` has no defined order.
    private var sortedTreeVotes: [(key: String, value: Int)] {
        treeVotes.sorted { lhs, rhs in
            lhs.key < rhs.key
        }
    }

    var body: some View {
        Form {
            Section("Deque") {
                Text("Queue: \(describe(queue))")

                HStack {
                    Button("Enqueue") {
                        queue.append(nextTicket)
                        nextTicket += 1
                    }

                    Button("Push Front") {
                        queue.prepend(nextTicket)
                        nextTicket += 1
                    }

                    Button("Serve") {
                        _ = queue.popFirst()
                    }
                    .disabled(queue.isEmpty)
                }
                .buttonStyle(.bordered)
            }

            Section("OrderedSet") {
                Text("Tags: \(tags.joined(separator: ", "))")

                TextField("New tag", text: $newTag)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                Button("Add Tag") {
                    let result = tags.append(newTag)

                    if result.inserted {
                        tagMessage = "Inserted at index \(result.index)."
                    } else {
                        tagMessage = "Already present at index \(result.index), so nothing changed."
                    }

                    newTag = ""
                }
                .disabled(newTag.isEmpty)

                Text(tagMessage)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            Section("OrderedDictionary") {
                ForEach(votes.elements, id: \.key) { element in
                    LabeledContent(element.key, value: "\(element.value)")
                }

                HStack {
                    ForEach(languages, id: \.self) { language in
                        Button(language) {
                            votes[language, default: 0] += 1
                        }
                    }
                }
                .buttonStyle(.bordered)
            }

            Section("Heap") {
                Text("Most urgent: \(priorities.min.map(String.init) ?? "none")")

                Text("Stored: \(describe(priorities.unordered))")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                if let lastRemoved {
                    Text("Last removed: \(lastRemoved)")
                }

                HStack {
                    Button("Insert Random") {
                        priorities.insert(Int.random(in: 1...20))
                    }

                    Button("Pop Min") {
                        lastRemoved = priorities.popMin()
                    }
                    .disabled(priorities.isEmpty)
                }
                .buttonStyle(.bordered)
            }

            Section("BitSet") {
                Text("Taken: \(describe(seats))")

                Text("Taken VIP seats: \(describe(seats.intersection(vipSeats)))")

                HStack {
                    ForEach(0..<8, id: \.self) { seat in
                        Button("\(seat)") {
                            if seats.contains(seat) {
                                seats.remove(seat)
                            } else {
                                seats.insert(seat)
                            }
                        }
                        .tint(seats.contains(seat) ? .red : .green)
                    }
                }
                .buttonStyle(.bordered)
            }

            Section("BitArray") {
                Text("\(flagsOn) of \(flags.count) flags on")

                HStack {
                    ForEach(flags.indices, id: \.self) { index in
                        Button(flags[index] ? "1" : "0") {
                            flags[index].toggle()
                        }
                    }
                }
                .buttonStyle(.bordered)
            }

            Section("TreeSet") {
                Text("Numbers: \(describe(numbers.sorted()))")

                Text("Snapshot: \(describe(numbersSnapshot.sorted()))")

                Text("Added since snapshot: \(describe(numbers.subtracting(numbersSnapshot).sorted()))")

                HStack {
                    Button("Add Random") {
                        numbers.insert(Int.random(in: 1...20))
                    }

                    Button("Snapshot") {
                        numbersSnapshot = numbers
                    }

                    Button("Restore") {
                        numbers = numbersSnapshot
                    }
                }
                .buttonStyle(.bordered)
            }

            Section("TreeDictionary") {
                ForEach(sortedTreeVotes, id: \.key) { element in
                    LabeledContent(element.key, value: "\(element.value)")
                }

                HStack {
                    ForEach(languages, id: \.self) { language in
                        Button(language) {
                            treeVotes[language, default: 0] += 1
                        }
                    }
                }
                .buttonStyle(.bordered)

                HStack {
                    Button("Save") {
                        treeVotesSnapshot = treeVotes
                    }

                    Button("Restore") {
                        treeVotes = treeVotesSnapshot
                    }
                }
                .buttonStyle(.bordered)
            }
        }
    }

    /// Formats the integers in a sequence as a comma separated string.
    ///
    /// - Parameter values: The values to format.
    /// - Returns: The values joined by commas, or `empty` when there are none.
    func describe(_ values: some Sequence<Int>) -> String {
        let strings = values.map { value in
            String(value)
        }

        if strings.isEmpty {
            return "empty"
        }

        return strings.joined(separator: ", ")
    }
}

#Preview {
    SwiftCollectionsExample()
}
