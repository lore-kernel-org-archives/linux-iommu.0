Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904745;
	b=UurKwjZf5xKse19l44cK2jQZ2trDIrWPTImOnSLyD2hoXZ1F9cmAAKPwNIpO+4yjZCOW
	 oMMwAQyRfSquv3xAjMhsR3DTIXi+Hr3Mnt79dq52hRE/M/MRBCdihIUlx5pI6EPizYsLp
	 K0eagrEwXjmrRz/5Ij6CZDKcHLog/KH6ACeyph3d3tArf6K4GNjQhqiaRmnbB9VR45QGf
	 XXbN+HSqFZWVfVtFOEiJTCW59tjAx4PLEWTqysvBn9g/uCwETadpDj705iBAUlAC+lIoG
	 wmw6SMXeOMswM1KiDiN/3+7qrMRyS2jbhsO4+5QUmju8tDndzufX3vEXWoJvqCq3IoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
	b=0nC3uetcnNwZswjrkAiZ8BZaepyMz1ZmQ976xt2BGavNlJ4QfIWV1ZEBuVRw7c3iVCv4
	 QS3xN0F/1pboDopGyTmv5nZfZIgf1qsvxHIEXTOd18Cg59XVxyI0p1dqfdlFlgcIhiViO
	 fmsOIw6QSMu6bDMiKQ+uCe+4/DBhQXosUJkdVRwnfwyip26DD7oXrZYUym0ia0KTgGuUg
	 El6LQ5iXKYmDQoGeierTqFov7odNuYVA6ffyQkMU3IzNQ72aDn2bxVRvt9qGxcQ3Af7KJ
	 rGRkzRs5xeDF8qNWOQFhcuyEbg87cQa9lShvei5uKhyP/giU4aitUTmpD0Ko5jlpNUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4hqQqwq;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A20606A334
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 01:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A20606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4hqQqwq
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so218325c88.0
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 17:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904744; x=1798509544; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=I4hqQqwqa/879hoDK9dpXyEcJlu4DwVMYCRYErNKUuW9Q6sDSXpumTtH65clqh97ct
         Emwg6sqv5tcVDT+l0dSf/aenDmvnEm/Fl5F2sRLF1W/2CjETAZX9VXN5SCXPfFX3jpb8
         w9TMSgL8/j7fS6Qfl0NLPHoDWymBBZR4Amo6aYsgBttEZs6jykAIJp9O2aaUUS4UJ88m
         q55JBJEvsnbP/QYeG3G4vcIEmqtgEXlqHxPv+53FuE1Xt1xYUD6GdWuS8+9pnAPI/5b5
         QbKOk97VkTTojder9k1/eOxa8CZyWlsy70uiAUpGYyroQzHEv5/u7jZWI0vT2/+iaey+
         PCDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904744; x=1798509544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R9hinrfGLTIubYSuemmEMiPlb//OvWffYgluPOQAGt0=;
        b=AVULVsiCv0L3mf6cj9kcfCxNxm+77CT46HxhXf+6NVudPhcSxK9eSNV0Bt1qlWqtBl
         OB/D7/TdKRNlzTQ4EoxhgVy53gvNKMe+TaUqF9rQgGKHBAANMTWLbKaBcSZ86JqPgVMG
         YzbkRi3MM7jcR8x3stVFusJcRpOLnhUqS0CHMgqqf/07ZhJUs8h4/76US/Qe/NJpd1Ma
         zYq3BlZv2JXbGFusN4JG9qMusIRf+qRKDjdybRRlAb6YKGwrNUqU8dsjwX9rlm1nYwiG
         TA1/Q9ME4CwY6CQT3GrX0zuWUZIZ5xEPhEJQWwZKVTfZySBMnZsctr9ICU63sUIivWGu
         nYrA==
X-Forwarded-Encrypted: i=1; AL+hErECPoc9TBHFRtNrYS+Gj23YmkyPdDWXOpjxq570ndC9lw87ClXSsm22CEGtGe2RWrSyoth1bQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFtGIvqG1ALrelRQeWBx5DXEmkakYaDkzU+npR8J7/xsMJeG6dJ
	8OaP68gpXF5+r3X8LbvNIBEgGBfgeIvoJbfRy6S9bjXEjXTwU/rPeG6+
X-Gm-Gg: AZFdTZff/jewD8cgqvVD7lEOEuGZYcZo7olKVbu61f7Fd+IkTGwzxkebHE9VNMZQszJ
	RmOXW1WQBFTGdIg4rGWESLV8Ir23Fo78/8aNyb47qOOhMgfNbblHaR+tTt2vMPfjbBRERnTMdr6
	3K518h/PRbeBwYWl4kzV2FXUnfqhqNoDoC0bz2W0nXGVaqARxlWd6EMNqZQlpjHkzl/UtGI8XL3
	BZrnEUQ4vjZlRA6xJdrFigLlJMx5MTI5AaVpBwCwUoXUhE5tVc0+M2BEQDy7BPMcVo+nQDzj46c
	uQKEasgqGekDjgoHT/LEmgjmXMUmK17mDpZRsnAVzuAwZBLKbv0nlpm9n6JDOUX+DecsardPd5X
	rIx451g13T9SvHgVGcItBwMpFaX8yqzreHF4xkZydo1tFMkJLGIXtMWoztP2ofZHOLwAXUmS5Aq
	G5YuFaeJY8upJuVtSWgR2Z0yAxyS+iQNfbf/NzTmwmgFWtFoKCT6V+KmHU39UHOGFardpMpDlwQ
	ybHYIod8U2Emjad1A6J0NGRgw64s82KFJJd5n/E3hgTM+iTfGLXez/fqo+DbyxZR5BvjLpd531J
	aufEJOUUw1TZZxi0dxxjInNsQbaHfRzwrRtlm7oYMdhQP483V+s=
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr676741eec.24.1797904743910;
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm30446933eec.13.2026.12.21.17.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:03 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Val Packett <val@packett.cool>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth voting support
Date: Mon, 21 Dec 2026 22:58:42 -0300
Message-ID: <20261222015853.1089366-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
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

On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
> @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>  	.tlb_sync = qcom_smmu_tlb_sync,
> +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
> +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
>  	.context_fault_needs_threaded_irq = true,
>  };

In fc543b428340 as applied, and in next-20261221, these two lines are in
qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
context is the same in both structs, and git apply of this mail on
fc543b428340^ puts it in the first one (offset 27, the other hunks 33
and 37).

So qcom_smmu_500_impl0_data gets the path in icc_init and
qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
to test.
