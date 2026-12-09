Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817726;
	b=AK2R5zzEzDhkRfFaOzQV4WMs8yE4QCY1GBOg+kFXWWWAtC8oIcGycGJjMtvG21Kuz/uQ
	 XcWIBxN5hFDtomkz7GhUIh9qdibMRArb35qubhff2xN4Zn3o93PwNJpJYZpeb/ko42ybq
	 /LmiFClX8Re3n3Lee4IKLTr1Kab31eYRnHTc9bgLbEwspRE3LewgGZfQX9MoywblF73R2
	 hYsXYr0y/n00Flnxz+r2qEwu5A9SSui6EYPl+cGSL8B950L8uMGDrIAubjVEdod+zZpie
	 2T7qfq4d341/6tOF1CSmd46Lc4bzKr1Ebh9LXkNEUtDmZr4bA75fSlrzyOSmrzTNz7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aQhLfC/0Ff+yK+2JJ8doQuCOFGBZDo91iDyftBeA330=;
	b=3yE4MlFTU+1cBVnGh0WIESqFu/g8jrxdEN0kMd74GdrPE8rQb294grtLWXL4pNEP7vps
	 ltHlknXw/0hJ1XDb4Pj7QmEIfnGZIpevlb06A5FX/Tmb7+QunetjQGD1W6wFH2cYR5TQN
	 kpCSjDBRXan7kF/JsMIANtQlwYgp4pTki7DXcDq5/pee5iDoCpvLXZz+9DLxYq7vmtrvw
	 rrY0phlG+Jk5NVZCCg49bS/IqcX/PpvdYMGutF3r2pl0ZI7rJCQ9jZaJE4/HAZex2sftk
	 a7j+CA3v6YFY+6UgNhJnxt0FflkETQoCUcxl5RHidvy0JvXyERozHRtDMHhvxiEcy4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewU4NZ3T;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60609606A330
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 12:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60609606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewU4NZ3T
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so457019b3a.2
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 04:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817726; x=1797422526; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aQhLfC/0Ff+yK+2JJ8doQuCOFGBZDo91iDyftBeA330=;
        b=ewU4NZ3TLLNPnISGiu2Rw6fqlUAaUat0owHULuU+NxAtP/uilLxI9P3x4qb0xLhZCR
         lGUXyAfNfABD6Ue1oBK6oJzYeOvlYmBlGXN+VBCn8exTh8HZ0BhlOf0hZ5VOfoAtKC3v
         IBV7Xr33TaFLJ6qRfkVUFPMxGW8AHiOaisrBMklK9uucqYEE26jqv0Qq05VuaJEJQqcS
         renA13Eeqmga/gsEb2CA1toJfHVw2iDR2bLAHmzkAalI7niDWLaRHXAFDgPepiKaWvBd
         twRi3hiXKi/baxWDhS0pFPKtNYxcT2wRqI8qSSpCARutv98s1ETg+ynKYMNXfkTYaIwC
         kZjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817726; x=1797422526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQhLfC/0Ff+yK+2JJ8doQuCOFGBZDo91iDyftBeA330=;
        b=tbOK31aWy4lDk8bOfzO0fhz9VVycqd6Iunu2OjDvsG94KJ6a2UTN+bNNqQpsVV9yDT
         JhUTF47EFcLc90ILnCMDrMlKIft3j+zvz7oOERr2xKKxEidAT1Tvwz1NPxiEqMiGYmBu
         hbGR6C4OwGj3o5yH6TuALmdI80QyMQQTVqDc346MaUCrn14USYlBcCFWGMHrZy6KFcnf
         srRzKNtHT4xm8ARk6YdcDB2CJ+5TuuxHh5YCETjGaBxOkl3vZOYXRtJ1Sh1qKYGxMPy2
         MBilOIEJPz7bmnihA+nDVfFU6gv0kkUqtYxv06hC2Jt1lmnZ/k2Zv6RrepCjAytWw/Q6
         oDVg==
X-Forwarded-Encrypted: i=1; AL+hErHa9NKhHuGEUDHvRyB9bNebWTflzg3hF6HF5Xq7tiCeSpOgsmcacBlacv/RYdxvoy+YHy4K9A==@lists.linux.dev
X-Gm-Message-State: AB4q+uG/BNTMHE23ZGRIz7NyTWMzVwI6xJYxYmwl+Nwdu/s3ixMQUFGE
	/8xXHiZ8A/NJGvsYxkRiTHuD25aurBMFjmdM3qADbKF7Wgkd57qyKQKf
X-Gm-Gg: AZFdTZdt520kaQfwQtwGSH/X7Jj4LTn7MjmelKBeOSRQO5eqTLANwEzd6tCyq56dln9
	R0KaKfNr9+Gci2ZMrVK54PqQOcxAM8boNJxj11/gylpAKD1Jbogh84PH+8w7010tZEDQ5ZGaOwB
	/zPQqNGonqX9mUALij/FozL2fGjrLzHgaAce5AuvwzfkJQLxg2W4y4G8A10gw/bwlbR+ydZZQ+0
	Ab2aN/DT38N4UmRpjBFTkT1qqJ+dQdyVSdojJUpcX4q/J52uxGOIIDuqVonAFoFkk59DvFIUbTh
	WvHLSO+JRZ80WZPu27QZaxe/kur00aoV1CTa9mm8jjv+ih3VD799zc+HyENPEabAvVPwQFV1xrh
	nlS0J8U1USpERfI/aDV15INbCfnV9eaEDmIDdBDpbQuh+Xk5zfj+9eTfyTfBT96ubNiwzfbuah9
	fxCPrJM6CmYld6wUHnfjh0Bk5Z6vdwqeFocq9dBLKzSz2IrrMnXv4yEIf5uIn/78oTjOV7+tcjk
	hv3XP3cbftMp7JDdZUE8pflBnhXi+nnAHakvM633zi8tZzOG4zo40RUHUBsfmJ58O0j6MTZdaHP
	yTNJm826O8IoFrP503/zBVP9GUK1eZAgxe8=
X-Received: by 2002:a05:6a00:2ea1:b0:8e2:a5ee:b3ac with SMTP id d2e1a72fcca58-8e4fb2cc4c5mr3040123b3a.17.1796817725531;
        Wed, 09 Dec 2026 04:02:05 -0800 (PST)
Received: from [192.168.0.129] ([45.64.236.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d3ad2sm1579403b3a.15.2026.12.09.04.01.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:02:05 -0800 (PST)
Message-ID: <7cd0bcbe-3920-4dfb-a66a-25d7c890d1be@gmail.com>
Date: Wed, 9 Dec 2026 17:31:22 +0530
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] x86/events/amd/iommu: Use a per-IOMMU cpumask
To: Vasant Hegde <vasant.hegde@amd.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com,
 acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org
Cc: x86@kernel.org, dave.hansen@linux.intel.com, tglx@kernel.org,
 bp@alien8.de, hpa@zytor.com, iommu@lists.linux.dev, joro@8bytes.org,
 suravee.suthikulpanit@amd.com, sandipan.das@amd.com, ctshao@google.com
References: <20261116115350.13740-1-vasant.hegde@amd.com>
Content-Language: en-US
From: Sandipan Das <sandipan.osd@gmail.com>
In-Reply-To: <20261116115350.13740-1-vasant.hegde@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/11/26 17:23, Vasant Hegde wrote:
> IOMMU performance counters are accessed via MMIO. The AMD IOMMU PMUs
> share one global cpumask, fixed to CPU0, so every IOMMU's events are
> read through the same CPU. That prevents collecting per-NUMA-node
> numbers (for example perf stat --per-socket). The mask is also never
> updated, so counting stops if that CPU goes offline.
> 
> Give each IOMMU PMU its own cpumask. The CPU is chosen from the online
> CPUs of the NUMA node of the IOMMU's PCI device, via
> amd_iommu_idx_to_dev(). If the node is unknown or has no online CPU,
> any online CPU is used. If no online CPU exists at all, that PMU is
> not registered.
> 
> A CPU hotplug callback moves the reader when that CPU goes offline,
> preferring another online CPU on the same node. If the reader had to
> leave the node, it moves back when a CPU on that node comes online.
> Events are pinned to the current reader so they share one context and
> migrate together.
> 
> Assisted-by: Cursor
> Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
> ---
> Changes from v2:
>    - Addressed Sashiko review comment and added lock in sysfs read path
> 
> V2: https://lore.kernel.org/linux-iommu/20261113150502.685887-1-vasant.hegde@amd.com/
> 
> Changes since v1:
>   - Rebased on top of v7.4-rc2
>   - Added hotplug support
> 
> V1: https://lore.kernel.org/linux-iommu/20260517114026.6817-1-vasant.hegde@amd.com/
> 
> -Vasant
> 
>   arch/x86/events/amd/iommu.c | 147 ++++++++++++++++++++++++++++++++++--
>   drivers/iommu/amd/init.c    |   7 ++
>   include/linux/amd-iommu.h   |   1 +
>   include/linux/cpuhotplug.h  |   1 +
>   4 files changed, 151 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/x86/events/amd/iommu.c b/arch/x86/events/amd/iommu.c
> index f332c7089bd5..b4ed454a0636 100644
> --- a/arch/x86/events/amd/iommu.c
> +++ b/arch/x86/events/amd/iommu.c
> @@ -10,6 +10,7 @@
>   
>   #define pr_fmt(fmt)	"perf/amd_iommu: " fmt
>   
> +#include <linux/device.h>
>   #include <linux/perf_event.h>
>   #include <linux/init.h>
>   #include <linux/cpumask.h>
> @@ -43,6 +44,8 @@ struct perf_amd_iommu {
>   	u8 max_counters;
>   	u64 cntr_assign_mask;
>   	raw_spinlock_t lock;
> +	int node;
> +	cpumask_t cpumask;
>   };
>   
>   static LIST_HEAD(perf_amd_iommu_list);
> @@ -131,13 +134,32 @@ static struct amd_iommu_event_desc amd_iommu_v2_event_descs[] = {
>   /*---------------------------------------------
>    * sysfs cpumask attributes
>    *---------------------------------------------*/
> -static cpumask_t iommu_cpumask;
> -
>   static ssize_t _iommu_cpumask_show(struct device *dev,
>   				   struct device_attribute *attr,
>   				   char *buf)
>   {
> -	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(&iommu_cpumask));
> +	struct pmu *pmu = dev_get_drvdata(dev);
> +	struct perf_amd_iommu *perf_iommu =
> +			container_of(pmu, struct perf_amd_iommu, pmu);
> +	unsigned long flags;
> +	cpumask_var_t mask;
> +	ssize_t ret;
> +
> +	if (!alloc_cpumask_var(&mask, GFP_KERNEL))
> +		return -ENOMEM;
> +
> +	/*
> +	 * Hotplug clears the outgoing reader and then sets the new one.
> +	 * Copy under the lock so a reader cannot observe an empty mask.
> +	 */
> +	raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +	cpumask_copy(mask, &perf_iommu->cpumask);
> +	raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +
> +	ret = sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(mask));
> +	free_cpumask_var(mask);
> +
> +	return ret;
>   }
>   static DEVICE_ATTR(cpumask, S_IRUGO, _iommu_cpumask_show, NULL);
>   
> @@ -207,7 +229,11 @@ static int clear_avail_iommu_bnk_cntr(struct perf_amd_iommu *perf_iommu,
>   
>   static int perf_iommu_event_init(struct perf_event *event)
>   {
> +	struct perf_amd_iommu *perf_iommu =
> +			container_of(event->pmu, struct perf_amd_iommu, pmu);
>   	struct hw_perf_event *hwc = &event->hw;
> +	unsigned long flags;
> +	unsigned int cpu;
>   
>   	/* test the event attr type check for PMU enumeration */
>   	if (event->attr.type != event->pmu->type)
> @@ -224,6 +250,18 @@ static int perf_iommu_event_init(struct perf_event *event)
>   	if (event->cpu < 0)
>   		return -EINVAL;
>   
> +	/*
> +	 * Counters are read via MMIO from one CPU. Pin every event there so
> +	 * they share a context and move together when that CPU goes offline.
> +	 */
> +	raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +	cpu = cpumask_first(&perf_iommu->cpumask);
> +	raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +	if (cpu >= nr_cpu_ids)
> +		return -ENODEV;
> +
> +	event->cpu = cpu;
> +
>   	/* update the hw_perf_event struct with the iommu config data */
>   	hwc->conf  = event->attr.config;
>   	hwc->conf1 = event->attr.config1;
> @@ -417,9 +455,93 @@ static const struct pmu iommu_pmu __initconst = {
>   	.capabilities	= PERF_PMU_CAP_NO_EXCLUDE,
>   };
>   
> +/*
> + * Pick a CPU to read this IOMMU's counters. Prefer an online CPU on
> + * @node. @except is skipped so a CPU going offline is not chosen again;
> + * pass -1 when any online CPU is acceptable.
> + */
> +static unsigned int iommu_pmu_pick_cpu(int node, int except)
> +{
> +	unsigned int cpu = nr_cpu_ids;
> +
> +	if (node != NUMA_NO_NODE)
> +		cpu = cpumask_any_and_but(cpumask_of_node(node),
> +					  cpu_online_mask, except);
> +	if (cpu >= nr_cpu_ids)
> +		cpu = cpumask_any_but(cpu_online_mask, except);
> +
> +	return cpu;
> +}
> +
> +static int iommu_pmu_cpu_offline(unsigned int cpu)
> +{
> +	struct perf_amd_iommu *perf_iommu;
> +	unsigned long flags;
> +	unsigned int target;
> +
> +	list_for_each_entry(perf_iommu, &perf_amd_iommu_list, list) {
> +		raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +		if (!cpumask_test_and_clear_cpu(cpu, &perf_iommu->cpumask)) {
> +			raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +			continue;
> +		}
> +
> +		target = iommu_pmu_pick_cpu(perf_iommu->node, cpu);
> +		if (target < nr_cpu_ids)
> +			cpumask_set_cpu(target, &perf_iommu->cpumask);
> +		raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +
> +		if (target < nr_cpu_ids)
> +			perf_pmu_migrate_context(&perf_iommu->pmu, cpu, target);
> +	}
> +
> +	return 0;
> +}
> +
> +static int iommu_pmu_cpu_online(unsigned int cpu)
> +{
> +	struct perf_amd_iommu *perf_iommu;
> +	unsigned long flags;
> +	unsigned int target;
> +
> +	list_for_each_entry(perf_iommu, &perf_amd_iommu_list, list) {
> +		if (perf_iommu->node != NUMA_NO_NODE &&
> +		    cpu_to_node(cpu) != perf_iommu->node)
> +			continue;
> +
> +		raw_spin_lock_irqsave(&perf_iommu->lock, flags);
> +		if (cpumask_empty(&perf_iommu->cpumask)) {
> +			cpumask_set_cpu(cpu, &perf_iommu->cpumask);
> +			raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +			continue;
> +		}
> +
> +		/*
> +		 * A reader that fell off this node, because every local CPU
> +		 * was offline, moves back when a local CPU returns.
> +		 */
> +		target = cpumask_first(&perf_iommu->cpumask);
> +		if (perf_iommu->node == NUMA_NO_NODE ||
> +		    cpu_to_node(target) == perf_iommu->node) {
> +			raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +			continue;
> +		}
> +
> +		cpumask_clear(&perf_iommu->cpumask);
> +		cpumask_set_cpu(cpu, &perf_iommu->cpumask);
> +		raw_spin_unlock_irqrestore(&perf_iommu->lock, flags);
> +
> +		perf_pmu_migrate_context(&perf_iommu->pmu, target, cpu);
> +	}
> +
> +	return 0;
> +}
> +
>   static __init int init_one_iommu(unsigned int idx)
>   {
>   	struct perf_amd_iommu *perf_iommu;
> +	struct device *dev;
> +	unsigned int cpu;
>   	int ret;
>   
>   	perf_iommu = kzalloc_obj(struct perf_amd_iommu);
> @@ -440,6 +562,17 @@ static __init int init_one_iommu(unsigned int idx)
>   		return -EINVAL;
>   	}
>   
> +	dev = amd_iommu_idx_to_dev(idx);
> +	perf_iommu->node = dev ? dev_to_node(dev) : NUMA_NO_NODE;
> +	cpu = iommu_pmu_pick_cpu(perf_iommu->node, -1);
> +	if (cpu >= nr_cpu_ids) {
> +		pr_warn("Failed to find online CPU for IOMMU %d.\n", idx);
> +		kfree(perf_iommu);
> +		return -ENODEV;
> +	}
> +
> +	cpumask_set_cpu(cpu, &perf_iommu->cpumask);
> +
>   	snprintf(perf_iommu->name, IOMMU_NAME_SIZE, "amd_iommu_%u", idx);
>   
>   	ret = perf_pmu_register(&perf_iommu->pmu, perf_iommu->name, -1);
> @@ -483,8 +616,12 @@ static __init int amd_iommu_pc_init(void)
>   		return -ENODEV;
>   	}
>   
> -	/* Init cpumask attributes to only core 0 */
> -	cpumask_set_cpu(0, &iommu_cpumask);
> +	ret = cpuhp_setup_state(CPUHP_AP_PERF_X86_AMD_IOMMU_ONLINE,
> +				"perf/x86/amd/iommu:online",
> +				iommu_pmu_cpu_online, iommu_pmu_cpu_offline);
> +	if (ret)
> +		pr_warn("Failed to install CPU hotplug callback (%d)\n", ret);
> +
>   	return 0;
>   }
>   
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index 3dd4ff145e55..f13aa858fd50 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -4077,6 +4077,13 @@ struct amd_iommu *get_amd_iommu(unsigned int idx)
>   	return NULL;
>   }
>   
> +struct device *amd_iommu_idx_to_dev(unsigned int idx)
> +{
> +	struct amd_iommu *iommu = get_amd_iommu(idx);
> +
> +	return iommu ? &iommu->dev->dev : NULL;
> +}
> +
>   /****************************************************************************
>    *
>    * IOMMU EFR Performance Counter support functionality. This code allows
> diff --git a/include/linux/amd-iommu.h b/include/linux/amd-iommu.h
> index 5c9dcf720f84..e3bddbe1c21b 100644
> --- a/include/linux/amd-iommu.h
> +++ b/include/linux/amd-iommu.h
> @@ -67,6 +67,7 @@ int amd_iommu_pc_set_reg(struct amd_iommu *iommu, u8 bank, u8 cntr, u8 fxn,
>   int amd_iommu_pc_get_reg(struct amd_iommu *iommu, u8 bank, u8 cntr, u8 fxn,
>   		u64 *value);
>   struct amd_iommu *get_amd_iommu(unsigned int idx);
> +struct device *amd_iommu_idx_to_dev(unsigned int idx);
>   
>   #ifdef CONFIG_KVM_AMD_SEV
>   int amd_iommu_snp_disable(void);
> diff --git a/include/linux/cpuhotplug.h b/include/linux/cpuhotplug.h
> index 1b6dba159bb2..468e61c98e80 100644
> --- a/include/linux/cpuhotplug.h
> +++ b/include/linux/cpuhotplug.h
> @@ -205,6 +205,7 @@ enum cpuhp_state {
>   	CPUHP_AP_PERF_X86_UNCORE_ONLINE,
>   	CPUHP_AP_PERF_X86_AMD_UNCORE_ONLINE,
>   	CPUHP_AP_PERF_X86_AMD_POWER_ONLINE,
> +	CPUHP_AP_PERF_X86_AMD_IOMMU_ONLINE,
>   	CPUHP_AP_PERF_S390_CF_ONLINE,
>   	CPUHP_AP_PERF_S390_SF_ONLINE,
>   	CPUHP_AP_PERF_ARM_CCI_ONLINE,

Reviewed-by: Sandipan Das <sandipan.osd@gmail.com>

