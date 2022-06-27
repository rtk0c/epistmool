#include "knowledgefragment.hpp"

KnowledgeFragment::KnowledgeFragment(KnowledgeId id)
	: id{ id }
{
}

KnowledgeId KnowledgeFragment::getId() const
{
	return id;
}
