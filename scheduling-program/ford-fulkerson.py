from typing import *
from itertools import product
import networkx as nx

def algorithm(people: Set[int], time_slots: Set[int], groups: List[Set[int]]):
    '''
    people - The objects that need to meet at different times
    time_slots - The time slots that people can meet at (not time ranges)
    groups - The groups of people that need to meet at the same time
    '''
    conflicting_groups = nx.Graph()
    conflicting_groups.add_nodes_from(map(frozenset, people))
    for group1, group2 in product(groups, repeat=2):
        if group1.intersection(group2):
            conflicting_groups.add_edge(frozenset(group1), frozenset(group2))