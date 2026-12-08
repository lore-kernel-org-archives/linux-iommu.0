Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698765;
	b=Vd6zbvl1+zRALFR9CpIBLy6u3xKuMKGkUo+vf37ehBl12P4VIZwdi9TzcoB/ObAUruP6
	 ZycQwOcCwGINUFApb+Lne2rXE/nm6IE0VxmLLsH8zTJ1mHu9Yg25JLVjQzymNyDf2PZr8
	 FS8Kf9PY3eofRUB6oj0XMDnzoQTonpjYqTKsPUKxzDof1ys10G+U/tQleqO8pKNSX39VT
	 BemPvUR3IfnKoP3qm1nSuxyYBe8u8cqVBAkH7e88VVMzlTpJllj+geNILIpG8bVv59p6p
	 81EPHyj8kyE9a4hMwE9lkkc+I2pGKrOhyBJggMUo1AuNEodlVdLBDamvsxWN1bhnkug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
	b=fQ3hgdVeaRKMmE2EKa2veR8LsMpE8cy5L78T6ie8h4j723bMJaI4q7deAhwAUwNT/FH5
	 xi/cKc98U3bes4F3BWPFZx2FtH7U+EezhcAbpmXD2wZQhLKGSzrYVSm1ynzJo1qCjRT3F
	 upo+AtP30DjyAZALN+YjKVhCtSO3ypOeABq/nYJ1oY9gVxrMiFwe9SXKXqEcNSpylXdMh
	 ZR3JY78+GWKpBjTSVaTUPJu1u98z/Gni7TggW6tdGjhltmRohX2M1Z1H6S6+F47pYldgI
	 ihRlofFzLBI5KR4Ge6cN31hQmSaihnndCLFcRrMicAHrjkXmweB5P1XVjmPzjrN711w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scaewkvy;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE741606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE741606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scaewkvy
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso876723a91.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698764; x=1797303564; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=scaewkvy8EtgHFiXoj8pPrtu+8cjfAr0pdcGUdKGaMOlKPp61UKtr8rpmss6aO+slI
         nmi0gMvV6aC+yXbRX+8FotmIoRu7ksREwBKh01sIKOIMXs3+49QRrKaJHLT9C8VCA+er
         2Q6NSVJbtBSHoSdorSVpHBH5F+XGrXuxBiQid1pEnWOtdtqOzvXvTYQNXuFQw3+qJopC
         GB89GydmWfzZbjhG/ZclP0lAYUpR8ki8Fn/RRw8e5Icw97jN8cU03GwqMQq1SgBqZwfr
         ipOJj/KhJVBtbVj9FCPhNT0FEd0FJpvEMGG1cJw2CNH+CALHJ96GblIy1wqG/Vc3fKdS
         VRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698764; x=1797303564;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=Ujxc120SihF7eS9w2/egj8Oi6jjEghNZwTwvwFGNB8MuC7VpBdWXXqBQaeUZ5gjYum
         FRgUHshxR3D03m2P3O2+q61ofSMOjH3L4eTLP7U7PgClbUiKxD0TR9jSZ0axRDGU29N+
         igLy+qdtSoxgaK4Q1n9JQuyvDTeprmrAunlnri8Rrgk8k4pBf9UVPnw4ukWVQWNBFtio
         XlSb+0Iwr0bVzp9XivqXpe7KaQqE32iKo1Hun8NGnkEiit3HXDVmcB05ZLRNV/0t8A7I
         86z3FLU1awBtwvKrxF0XAmDA7jd9+zgvoCAvgxOZJGcyREhQzhCggh33wR6xAruMHOhO
         aLqA==
X-Forwarded-Encrypted: i=1; AL+hErGQRTApFp+okPDcHPH+18mXPs9mtJ4MjSms8CALRgdiHvY1TSi/Prb9gcEin7gdzURkf9IkeA==@lists.linux.dev
X-Gm-Message-State: AB4q+uETiQflK5rCaEm/uykGraywiCLaWG0NfbaGfQYOqsqMqYgXxVGN
	FZAKZrfUcOpu2Z1MP71hfwHz4v02ee3soTW1P1fjY18gJH37Y01s/6hG
X-Gm-Gg: AZFdTZdoipt+5sgtO3oaKyOuxkvG4atvbalVWtq/e+aO2pLF6bEzr4TrWijAHduU08J
	BIZQbJmBnyQ42db3QtlQ/s6SHjbGhMXRAxvOMAAeXH9REO6AkhW9HpXliNAei+jMLnxU+owHDHc
	gNvmauXP6d9MsZWNsqp5Bh0FWJqdrt+L1Uake1sXWqjX4wdAK2npDTEQpxaxgsRLK3UYohZofpA
	YzvolqUAf33GVX+jPiq4/iLYCV1a2FFrZW6MLrcQcRWL4R9UoFAmuTpEealFe7jNu4rp2gY/njQ
	ehQf1NJgtrEjflKv8Mcx6QAxEazGWF3Zge1oT/QnpxgPI8v8gnrx1eNif/rCxb/1cGIS5Vx/oKR
	OPAF+oPrhASa2CmA67Xh5VmC8+bamZ77u4N4SL7fn9Htk42Brk5KvbJ+kd+7Bf5xBisyLu0EJt5
	62MmyA8S4jaDEveNRWfl1CO9f2HbcJcHAjFuaDRIwmq/dkTpq4vllyu7TIxUH9h88IuKYgaPRiP
	gBiVRYk279V5VRXLj515ZrD/Xhd9/HNClpAoswuyu3+FllL+r+ImYaCuMbrFie+Hhk92JemY/8U
	QKXZfg8UA4M/K9wqaapdVcrwTt7wM5+Mvb0=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11578076a91.60.1796698764040;
        Mon, 07 Dec 2026 18:59:24 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm1760609a91.4.2026.12.07.18.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:59:23 -0800 (PST)
Message-ID: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Date: Tue, 8 Dec 2026 10:59:10 +0800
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
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
From: Wandun <chenwandun1@gmail.com>
To: robh@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 baoquan.he@linux.dev, rppt@kernel.org
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 10:49, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.

Hi Rob, Marek,

This patch was reworked since the version you reviewed: the marking
now runs from an early_initcall instead of unflatten_device_tree().
I dropped your Reviewed-by and Acked-by accordingly, could you take
another look when you get a chance?


Thanks,
Wandun

> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index a5cd8c2fffc3..4c1ae270814e 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
>  	reserved_mem_count++;
>  }
>  
> +static int __init fdt_mark_reserve_mem_nodump(void)
> +{
> +	struct reserved_mem *rmem;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
> +		return 0;
> +
> +	if (reserved_mem_reserve_failed)
> +		return 0;
> +
> +	for (i = 0; i < reserved_mem_count; i++) {
> +		rmem = &reserved_mem[i];
> +		if (!rmem->size || rmem->dumpable)
> +			continue;
> +
> +		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
> +			continue;
> +
> +		memblock_mark_nodump(rmem->base, rmem->size);
> +	}
> +
> +	return 0;
> +}
> +early_initcall(fdt_mark_reserve_mem_nodump);
> +
>  struct rmem_assigned_device {
>  	struct device *dev;
>  	struct reserved_mem *rmem;

