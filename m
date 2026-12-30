Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660815;
	b=iOoPOiisEohCNWS/v3RK64Sqs6v80BiM2gOrV+HpnW+QcX1XILL667W+DoAxlqzG2zi0
	 xZ8dI4yRzmcYCqF0Q0uPm37NjLAR0wTjzIrPqycdES5GJsRVfDOARODtRngJZMAn1mgSO
	 0vETOKqfiWQQffCIlX4Xtzfs9EpK5Y1JyZNOBuztcuK0Qa1qOhBTiomAGIGSG0KqIGktI
	 g5gI1NMmdl5j0dFuYvrxO3MusAjiZDYAvffICGS8ByRwkDFS0GJASJMf+iYeuy9K/k2EK
	 vcOIS/UQL/9v13Odu0j9qdALljxYR/rOuQ0JNkkKkfIhPRtpYq0MhQrXoEpY87P43ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660815;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Kk5pJj2S1V9VZVcDnx7Nx0eBlm5kXZL/G9nnfQJkDl8=;
	b=ZDySmpoJdV+7WG/bMIzNXc1FNfBjQk320aZPWlvOrqLvR2KHIz9hpIeKo2mQDIpfZbrM
	 52GINYTnw4hjf4EpOUTfdP8r/yWeJJzOLQegtNdM6Zb/l3Px1KZMRoQcdF5E6U4MS4M5w
	 E5iprdACJs2hoKamtmX/wFC3cs2HOV85uKOzFRSEmBqtAJh0HwKeef4d5I3BJKrvqDpI0
	 D2KpbdSePatR8dxlAQmUSJRtwW06uDh0Rs5hqfY2wusVTf+f9/rLkys+dAMRpAahGUN3s
	 6smNo91Tx1wRJbiEshtxylX+Ejqt7yB1Pe/hVXPIcOnF63taStIXRjgWqpdQUoF+o/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18EBE606A31F
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 20:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEAGTZS3YjVrrC4EAA--.9954S2;
	Thu, 31 Dec 2026 04:00:04 +0800 (CST)
From: Zeng Wenzheng <zengwenzheng@ncti-gba.cn>
To: iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/vt-d: Annotate lock requirements for context and domain helpers
Date: Thu, 31 Dec 2026 03:59:47 +0800
Message-Id: <20261230195947.2548370-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <4bed1fc3-c5d9-48de-bf62-b7fde78ac20f@linux.intel.com>
References: <20261228183148.1715174-1-zengwenzheng@ncti-gba.cn> <4bed1fc3-c5d9-48de-bf62-b7fde78ac20f@linux.intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:MgGowEAGTZS3YjVrrC4EAA--.9954S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Gw43WFyUWFWDJFy8CrW7urg_yoWDZwbE9r
	yktwnxG3yqgrs8XanrJrs8ZrZ2kw4Dur92gw18KF43tw1fWF4UWFZFvw15Wr1fG3yUKFZr
	Gry8W3W5Ar1xJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb78YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW8JVW8Jr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY02Avz4vE14v_AwCF04k20xvY
	0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I
	0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jr0_JrylIxkGc2Ij64vIr41lIxAI
	cVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcV
	CF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIE
	c7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IUY5hL5UUUUU==
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwATAms0s+wEzAAIsS

Hi Baolu,

> None of the scripts under scripts/coccinelle/ checks for __must_hold, so
> this can't be reproduced from the tree. Or not?

The check is in scripts/coccinelle/locks/must_hold.cocci. On
a79543c10b20, the following command reported all three functions
before the patch and none afterwards:

  spatch --sp-file scripts/coccinelle/locks/must_hold.cocci \
         --no-includes --include-headers -D report \
         drivers/iommu/intel/iommu.c

> That's only true when the driver opts in with "CONTEXT_ANALYSIS := y",
> right?

Yes, drivers/iommu/intel doesn't opt in. I enabled the check explicitly
with CONFIG_WARN_CONTEXT_ANALYSIS=y and CONTEXT_ANALYSIS_iommu.o=y
for testing. I should have made that clear in the commit message.

> The "Fixes:" tag is wrong. No bug is being fixed, as the commit message
> says, "All callers already hold the respective lock".

Agreed. I should have omitted the Fixes tag. It makes sense to add
these annotations when the driver opts in to context analysis.

Thanks for the review,
Zeng Wenzheng

