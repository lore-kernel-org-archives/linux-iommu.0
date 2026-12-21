Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846482;
	b=z49+yNXwwnlhnaeaasHuz5O3ie6DtSBcEUzjzg6KWogSQ5v38Z9wdLJgO/sDoVB9ZxhV
	 8BNtHm/i3nsa1glDiBKq/vTods6q5JcbRcg88aQlRt/4JbEqsqiNajZZfyjt/hICo5Eef
	 S+5MpTAQX7tx/C1gg9WVESHTFa20+MsiV0TMciXvXul2xh9wbCUb0r55EDZdApG+yPZgY
	 L2z0Z0Y+n1hb1J62b6n+iZYUCqlpZwgwdtOm2MEQXLy59gaHwCf0IHb9LavMWHUuAqSB/
	 m9jTFhPRpSCK+GQ+I3pPxxMLOocXXOYwSK6HFN6Zsq4fa/n94qtQYS65pPMspRH4lVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846482;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qnyCZ7LAqRgI5h+rINwlUwWbVoCjKTtSGXS/i86Cg9A=;
	b=bXP8fA9XIov8nurqac0/viK2gjmjk9U/aXzFu1Tqsa9CQrunUg3BWBPlx0gZaQ+Jp0Rc
	 3d+TA3+gHjbmCorxXY5kdkkOKbE2WX0hNf7Racd7Cm1IjUCQMRfTmNtAVtai1suMS7O/m
	 xP/u6EY7iTrPi9yljgClzWlrJUimrbFktXX71Q0bpsn+ldeH/Kb3ez8JutDbqmhOUtCRu
	 IXBF5xXX3bLsYZN31Ex8s0Ow9xu/4mOacvJ+285+18/P7T42TR07iaPIMO5XJGClcx+O9
	 TLPdyRH03I5IFCHldn18qWWT0esp86upM8HIFDgBMyBLhNQ/kSC7cWUsh3XsMaugetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NKNaFEvl;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 824D8606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 09:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NKNaFEvl
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F34C51576;
	Mon, 21 Dec 2026 01:47:58 -0800 (PST)
Received: from e145574.arm.com (unknown [10.57.1.188])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2C21F3F85F;
	Mon, 21 Dec 2026 01:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797846481; bh=BCfsZqOOt8u58c0l0wFz6bHoka4c3r1PWUQvxcxv0ZM=;
	h=From:To:Cc:Subject:Date:From;
	b=NKNaFEvl7xUE9ZcazjYDB82KLjnScmeVcogweheFwVLkMOfxJW48kViFI4iJKMpvx
	 os1+tIwx0WuKPvMhcBoTYn3zBKLiULN/bYPVUqGUJCqVnrJr7kK0+l+gZTSyVDoM1Y
	 ON9fT6RvjX9XK9GYDQNOAWb5xTvFbwBVyJXTZRWo=
From: John Garry <john.garry@arm.com>
To: john.garry@arm.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com
Cc: jgg@ziepe.ca,
	iommu@lists.linux.dev,
	jacob.pan@linux.microsoft.com,
	baolu.lu@linux.intel.com
Subject: [PATCH] iommu: check group->default_domain under group lock in iommu_group_store_type()
Date: Mon, 21 Dec 2026 09:47:36 +0000
Message-ID: <20261221094736.200413-1-john.garry@arm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The group->default_domain != NULL is not checked under the group mutex
in iommu_group_store_type(). Then we later dereference the
group->default_domain under the lock.

If all the devices are removed after checking the default_domain
initially, then this pointer becomes NULL and we may try to dereference.

Move the check under the group lock.

Fixes: aa0958570f24 ("iommu: Add iommu_init/deinit_device() paired functions")
Signed-off-by: John Garry <john.garry@arm.com>
---
aa0958570f24 is the first commit for which I can recreate this issue.
Maybe 49a22aae7d9c is more appropiate (for the fixes tag), as this is when
we stop guarding the deref of group->default_domain by a device_is_bound()
check.

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b486b8bbd1fc..574bb324760f 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -3259,7 +3259,7 @@ static ssize_t iommu_group_store_type(struct iommu_group *group,
 	if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SYS_RAWIO))
 		return -EACCES;
 
-	if (WARN_ON(!group) || !group->default_domain)
+	if (WARN_ON(!group))
 		return -EINVAL;
 
 	if (sysfs_streq(buf, "identity"))
@@ -3274,6 +3274,10 @@ static ssize_t iommu_group_store_type(struct iommu_group *group,
 		return -EINVAL;
 
 	mutex_lock(&group->mutex);
+	if (!group->default_domain) {
+		ret = -EINVAL;
+		goto out_unlock;
+	}
 	/* We can bring up a flush queue without tearing down the domain. */
 	if (req_type == IOMMU_DOMAIN_DMA_FQ &&
 	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
-- 
2.43.0

