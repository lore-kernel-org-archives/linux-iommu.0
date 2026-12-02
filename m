Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205654;
	b=OTSvhpQhG6rtR6RU1GGbboCZrBzaWkRflfzRgdDeq8nDaq9YkNwPeu5TXWGQerIkBd7b
	 FA+/heT3dc06nGa66+FN+lBgvvepokys9GYmbE9lPYuKsgwrzPB8FKJh0vK+izIMAO/JA
	 774p4JPAxGdVEklWIZMAZZYojqfUllM/ieTS1bFOkoN0ZSJ+UKw+292vsIR+IZzFunrL9
	 MptJMYK0zcYY1tJ4TmOQn4kWvCnTEDUdMsZhAi0uyOHmZU1x4Ye7BQuDEnIlCy7M0rx+O
	 ahqm1oTbY2q4v9EaL+sDsR2LLYsrbWpYjNelW6lacmMncUREm00du3/70oIoFLb3dSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
	b=YaGMqZE+/JuLCQ/fduFhrexGzRXiI5AAtvpe9TyftvHuo7f1FMyyLjAxnN+PfEyRTZVb
	 mPDtv+6QS+KZ23FDCABNDg2IpltmqJEcJma88CraUzYGyQVANlR0PdlLygHdTm9KZCbEA
	 UUDR/yOfEMgMkn88ToDA4Yl29uOGfCnyWMP7XsIJEU25u0HHTDfcKOGjk6uC01JD1c3NP
	 KR3s1ixC7o3eSTc2PGeoFL8br0ZXQFU//b19vqZDjmamSWgHsU8OQo1HV0Ngiy2cscQbw
	 vf57VLIy2GmAlT/RDADIP1oYJWmaUZbEK5aAilbUtCsLGgitStptyzChE4ZnweES20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEH7Y4qC;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F850606A32D
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 10:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F850606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KEH7Y4qC
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c513a854320so1107330966b.0
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 02:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205653; x=1796810453; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=KEH7Y4qCvtlgxX7tNThSAY06rfThfInVfE3Pf9eARwW6ypgxkJh9zMlMKX4UvwXbab
         kKLpFElQbxuNOtm8RTqfZGMoZiDzAM7MNTLT5aHaxSr65L2eQJD9Qrd1FpQMeu7LzZIA
         2LcKFHfstNq2URZQtUqwpnJF1ibxoUuxfneDjmVAtoIq55xNKEHQTw/RDAaZg8EthbEo
         S69rMZTRMkv7ajudD0XvVBO3kfICpSl77tM46cJ7pXb/saBVktSQ2N1wcgGwfs7sqD68
         0SqH6topnb3HPiT3UBRl+2AUeeQWhjM3q1GKMX/AJRf6Eoj2/5tzN9/B7n9qLsw+eCzi
         dzqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205653; x=1796810453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=y7uRGr0BX2wzoZaOGQH4U8HtPTQV81N9ovvr5O1RKhM2JvMU6EozpwarV5I1v8bnWx
         78my9bBvhlZQV9xf0U+00t26vB5QHmu3fRNV8aXYMwnkCMQuvbnaYrHVwP2zuGOSc7XB
         u92Mv/hP78wT8NBz6n1RLZz1k06tq980cu9UYdlnLDfB3sZBj0eRxm7QGp+v0D9BkHPH
         SkCeIvEfaoXf/P+eEDs65KxKx8q1Q3BF2l09CJ67hizqnpgCZS9FlqOYa0LYGdyo3rPx
         aRVqKS9GPeGfnL6suorSha5cJyOuSqEQoj8viFbtyzEBgxVw73SQ9gmE2w49sWjhRsZP
         //RQ==
X-Forwarded-Encrypted: i=1; AL+hErGAVvYEIru+2QM1Ykjb7Z4awX9/wWUoicsP9TeKixCvZCY929TuWLhpDGFafPBSz5bz4TBMmw==@lists.linux.dev
X-Gm-Message-State: APuU4Z942CSyI+bj3Gdgg37bAjPkU3mcPD1VfmJwD99K1/MtAUai29fu
	tjuToifYn/FjZvLyLk2Urk6MAzNdtG9A0SQ5XQJQlmzcpe7+i58Yn437oevhKu1jYg==
X-Gm-Gg: AZFdTZdC0Yhw+iioMSCI2vT4LzsmLc0pcreyNfGGNpGMDONuku+5VqyiRzbnkkLagRR
	CIzdIfOmkUfPuPk+KOP5n8X/aryBIOOTvoJrtdTF/OyHsP2mFOpb/dpi1Rs/NUjrBG0gkf0wgk0
	PxWNZJudR0EyISSKdFlijjomzNHTD0iwIqveS1y8vErjyzTKszt0wfYKsvM6Zq5ci1Oag5YoFJv
	uuLeYR2+f2lxTDyp0G5KIYl20AJwhXfO2jc8Xtik3j770B0DWSkemERUintY1HyO5ipxVuVxrjt
	QJ/b2UTCt5q1PatCV76RG4SMrR8FI8CZlGgD4XI6Dt1OnTtGhiO4X27AQBTYYsumyPEDVhTArqS
	DY+UaZHH4QXNs3+z8Ymfcx3ZnpMxbJZ0BSou01xX34xadtpyvQ41tXGudUTO0/UgqBtP4ebG4ko
	SzctINLOuQdackzB5Nfg0iPM9xSBdmi+2YGSp6s+fChDCyeAN2W10pNIosMm7aFXSVj09EK4cQe
	6vP0/3+raZZPpR6hEUsR0WJ69MVpWypkHvl/oWIiREonfa1AnY1gVedNfIxxuoj7M669ZpB0/fu
	svQyuQLThzTfuwxACV4pcEAtaMTu7PdOTTFU6ESGFV8mnDcixLUk89U1w+54df9eh1gKWLp0mgf
	gWLz8y5z6+jt/0y3E92KW
X-Received: by 2002:a17:906:da0e:b0:c46:a72:e0c3 with SMTP id a640c23a62f3a-c513a84dd04mr2658000566b.16.1796205651971;
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm692933766b.14.2026.12.02.02.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Date: Wed, 2 Dec 2026 10:00:47 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org,
	ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org,
	danielmentz@google.com, linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 8/8] optee: Add support for lendable-dma-pool
Message-ID: <aw_sT2Za4HvDFBDc@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <20261111110738.872947-9-vdonnefort@google.com>
 <179578166371.172025.1170602724631713692.b4-review@b4>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179578166371.172025.1170602724631713692.b4-review@b4>

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > When memory is lent to secure world, fatal CPU speculative reads can
> > still occur while it retains a cacheable mapping. Use the
> > lendable-dma-pool API to unmap pages before lending and restore them
> > upon reclaim.
> > 
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> 
> Thanks for all the rework, the OP-TEE changes looks good to me. FWIW:
> 
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

Thank you for the review, the new approach looks better than what I had in the
v2.

-- 
Vincent
