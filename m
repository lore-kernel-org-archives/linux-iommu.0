Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797030816;
	b=t6LqUlyproev/uCbOxvIjAULZ0pfNi3gLOFgeLARE1Q8PEViyHb+yjYVo2fTL5gRQlJy
	 ZcZx7BYlcXIz+62s5qUwQJPuLU5UH+DozlmqlsAg/pXyGX9+ZpvXDXrS143WyeBHPEo3f
	 ewbJ9hiQQBgYAsp/L547zo3RDzNHpOeML/VtY9jYTjhg9LRq3Jlhn1cmNobAlabWDmWiB
	 r1jIajZdNa3/8KrTGhMdQdgHDbs2hdWEXQWRpRTdljdf7NmuG3jmJZn7Wp7sgnUJCOIdk
	 2WjD0tAno45aHiZ8kfklM5rDPs3kWn9MjfwN3p3sI1HtxFMesdFrj8CDqTa6oLyHnkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
	b=blj3Y9IRcFgxuRqOVRg6w/h3bu/6L/2c1iO09iU95o8QCEFkEBOVl+LpgVAfeX0q09oL
	 w2jF0i2qHyN9VMmVTHn+ogjiDbNBKYkpd7/z2S/HyUr9mSFDoZtJEypqldw9UXk1DFbUl
	 s7GJ1PwW4ETD+nXIzZhK1YNzFB4BRb3c1a4Ho31x6oei0gDomHTvntzZSuADe1umQXJDL
	 rX34k0x2KyUZenDr4qtQzPHeCzHndnm+L8OQCVrQGjjS8pvoGNoeUZpIIRg9CEJiXRIh0
	 eIb3QQ2JzOI7PFY3+h/Bgmq3KDHXN10VRSHCiLtH7PbF9kFOy476Nrp2rZAlJ+AyvNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ5bGPPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CF0606A31D
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 23:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZ5bGPPi
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b724a664ebso14081057b3.2
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 15:13:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030815; cv=none;
        d=google.com; s=arc-20260327;
        b=n8SjxcFPAAPr4MwiemReJ4CdKL89cAvNaFLdGMoVAwnNEJh7X2vZUKJgAh5w9hwh0K
         JqRxHLYwPcaEb60MskecqqgaZuf1vmMvj8U6PCmFeIVgRYxLX9/nBt+8UqsXE7tREp3X
         /Hq+4ipAEj0KjqmJer5e4oJlPfbZsdIzDpq4VmumlUkwCENKOtdNkOggUdveTvSXxibI
         kr/+j12aSE2h/VsPnPic9FYVn6HItheMdGJWo46h/GYXOAj/kiYZWtHsxUivphPHKJrm
         fQ3RqwMRjNrfZBM7BncsqyKGkdySukEOh3dNjrWPwlaErwkmDIJFwin73NZN6C7rgW77
         UreQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
        fh=pivkB8P2p/MnhVnYerrlOZQitQvhICZhFpY9UuONS9M=;
        b=ihfEwxuiZuL9ScxBvJmqP6/dIDZkk14l0AIpwdGRPHFHo3gJ6Khwfp87CUWu27BOus
         bjT9GJNNEmcJjXucv6ZzuM5boj/cKINCiVhkBsSScrBOV8hrztbsuBe9a1bbah65h1CZ
         pjOfqF5LIIaBldo7srmgyTIK1bFbGUwN82ERGNuciEcqC24eN1qL1nVx66ICeMCfHL6z
         fiNkuFgAs1501qAJue7j5h6rKLu9NpeVkjSX1tuqnot3vQP3w5DEyg1Hy4LucA7aEkXl
         MQbi1Xwr1rvYep4EgErunOSn0cVWMqSvcjq7wPdhEUSp6GR22x4D/qCeUePkD2JFQyKT
         velA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030815; x=1797635615; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
        b=EZ5bGPPiSOqqhlSBoOVvHDBEwsMDJxieHYV6HzbBE/3iebsgjUxyIFiPLdEFIkzDlS
         V8Rzoij8AvCh3rk5A1uN3Slof1l+56H+aGq19d24Zucsx0742NUsRI+dTqI9OQqzvyfe
         jpYyHVC1jAQfeFUVr4TazV+3gvyNhrdJ6oFHYIworyTIznciALdfLqTRpBM7oJjNLPbT
         k+DJAAKjJmA247wwwHYq9vDnjxpHQfhvRrUJaKKcMxLnDyUSg5jwlAOVTjBV3UUbAOv1
         QX9/EuHVYo8F2HiIf7iWIbbqNYwgQFpELpRvxvrccDibPpcAS2rsYmulc5irSc9ki81n
         ZCrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030815; x=1797635615;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PHtd+PWUqK7pJ4NsgFAx1LYjNhirW8I1HpAf/uAzRLA=;
        b=FoKtVyp9e5ureyWNLYx7GLYGfMckBKnk0qxRqBc73jgcabaEoO/5gfixll1hTSXpzO
         9eP9yzvuJ6FRa21XUAafJFySC+gNyZLS20pVn4CRmfXzH9YWSfmhV6mhoAx2s7U32QtB
         2GPMveQoHepAoN9U9CvcAN7lpspVuUVW+yQmbYgPj5GHc/uChG1bl9PEzSqEZmFeGYUi
         iK1DgyVkJXlOwwoKjAGjBisLu9SH0S/6m/lA8b6LLqd1x1GnyLOyE1RTw6ejl5KZ6vKy
         vJtFt3vvIPT2YpTG5OmuYD72lQ8MYApegwry7YcUKYGBouEhlaSgxY5xEezf3C6GmKES
         uONQ==
X-Forwarded-Encrypted: i=1; AL+hErG1qzINlhH8xX/n4BblIeq/Va5ACj4nhGZt0fjTCbIJZetQKki1yhNhO66zA98TDdD02ev/zw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFfh6Id2p8kuApqLduf+MO7A3CpyjXM+nA5fgsfOzC78Hckd3hf
	mgxe4u2oMXas6twDQUlUwT/s/oOqvREMDyXNlAx3MnMugdzSx7exz2j5p4IUacWfOI7pYc2LlkA
	/BNuqDUWp6Fktuy12GL5u9XgciN+Oyx8=
X-Gm-Gg: AZFdTZfyUWDZCdUdT6KplOBQtM8iUZkvZtafQ1oOgtaAGawLGUtFfzY6QTH223w0i+b
	diNI+puA49OLJhi7ndbeNxtAY+d9av67J8BEyDTv3Zzioryjw4TGO1pFo7d8iifm7XEUNgPx/2B
	UUGb9HRBQvYouUMhgnMjNMOATu1qAQDi/rg9EQ+Wy1Diszpx6r1kaQhV0I1QS5gCKmTslR3Y1Tl
	cGl1OrdUzanHfV98WaML4p8q99/bhbZ47HRFbwM/GWjIQyA6/P3s5kHDomzHCHcdQA+0WMhsvLO
	SW7XBxsi28wXOAx1bTfkYi40tD5LLq30js4AtsuZlm4B0X1m+w92Jbn4zxZSVggXL1bDK9st+S/
	lmN06pJZXhd5HhaVDaEmWtrykUrhmsQbnJLcPAQ==
X-Received: by 2002:a05:690c:288:b0:8b1:55ea:c6cf with SMTP id
 00721157ae682-8b772737b1cmr729957b3.52.1797030815332; Fri, 11 Dec 2026
 15:13:35 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMmVqTEjaOnCvWHG2PWKeJcFa8Qn9rVhYpSUcw_kv3KmEXP+Ww@mail.gmail.com>
 <CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com> <08c27b53-a8bf-4868-aa12-6648bed1df17@leemhuis.info>
In-Reply-To: <08c27b53-a8bf-4868-aa12-6648bed1df17@leemhuis.info>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Sat, 12 Dec 2026 00:13:07 +0100
X-Gm-Features: Aa3M54ooXbU4olb9kfoOl9R-AUHOKXf7St4-Z7wcmD31SaLjVDjB4hxEbeVcOU4
Message-ID: <CAMmVqTEmQjsPptUbZ=xc_uxyU3-UjOv_ubA1oxa_vRjWMkJwcQ@mail.gmail.com>
Subject: Re: [REGRESSION] iommu/vt-d: Haswell SATA DMA faults with 2MiB
 superpages, ext4 corruption
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: David Woodhouse <dwmw2@infradead.org>, iommu@lists.linux.dev, regressions@lists.linux.dev, 
	Tobias Laas <tobias.laas@posteo.de>, Lu Baolu <baolu.lu@linux.intel.com>, 
	Laurence Oberman <loberman@redhat.com>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>
Content-Type: text/plain; charset="UTF-8"

Indeed, the patch solves the problem on this older laptop. I replied
with a Tested-by in that thread:
https://lore.kernel.org/all/52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de/
