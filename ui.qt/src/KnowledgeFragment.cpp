#include "KnowledgeFragment.hpp"

KnowledgeFragment::KnowledgeFragment(KnowledgeId id)
	: mId{ id }
{
}

KnowledgeId KnowledgeFragment::getId() const
{
	return mId;
}
