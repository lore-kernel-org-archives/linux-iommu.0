Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305305;
	b=SYZSQHK6yPRHJ2QloUvJV6dtq9iMT3fdYXrt/lHBr8ittcoRjLoOWwYsDH3ZJcZB+cO9
	 U10piIxFt2IAS3HFHYGSo9Kp4Y2ho47KWSy4qa5lilblPj7JOM5vauFhqN7Sqynybdk6I
	 jXwzN2pqWqwjUnWzvpXFRgoTgkxARgciqo1REoDjP0ICdiwxk7IelTyvXHzpdztqGSor4
	 VTFNEFhvVKuFibNtlpCDs85WmdZZTr9mDQLLv/3ja6rMxU5EUbQYlet3tMNBEMTIyY5N2
	 QY5Zaag/XRg6J91kZDS86Zbrhn2OrWlmjn9AeiGNczpYxDnrzUF6TINdcVszyx40TZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305305;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=RSAnVsChTWZTgC4ikz9iTb4DPvVgw+2u0grwPAAmUIs=;
	b=MAh2NfFNh92LzXTfT3N4TatSvL9sA6VKxPtOYjzs2jV6fkm1GqLmfNQXaoCBFOj84Em0
	 dftT8ahB19K9PJf3bWuJ4OBVl0Gww1beV1F5Fxj0mY+UhS+sg4pC2DYi1I/hUjqUnJMYk
	 OxaSyQv6BKEo8bZvBaFh8nSvN3hwvo0oFuHvWQ7LHYCa0N5yzN6kwiQCbhHg5zeqesnU7
	 sOEpVH26b0VblWYheDzWJBfccGCinD6KNxV6OmzDifw2bofYQ4d7H0YkANGfnpvKgFXoc
	 xCuK0zZaA7K1BrklfGHFAd4pO4De/NOwBwXiGzD4Ei968bFcs3jHvIlKqjEPUtK1K7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVPt9L8i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9307C606A32F;
	Thu,  3 Dec 2026 13:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVPt9L8i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670A01F00896;
	Thu,  3 Dec 2026 13:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305305;
	bh=RSAnVsChTWZTgC4ikz9iTb4DPvVgw+2u0grwPAAmUIs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NVPt9L8iNV7wcr3VP8sVElxPs5uwznb1QPTrBHsZahLFk9f5FM9XItXFpdzNVSJ5Z
	 8FTmr4oTM6YZLXlkTTrIAWid0JgyNEXnWWu+ry0MRgjG3Gaef1ffXTMIKFIuJOe/2F
	 15n0PSfFMHZj/9LsmYezxm4K86fqHcIl+uD9tbC/8jtQNWjd1Kk6WA1xP2wHxeCKuI
	 Ls5hWjvuX3qCqVGvZlTG8oFORUI8zEbE7sIEHro/Cb5sodirQkBM5mdREia0uMsDzM
	 2SIdky+ECe9XQLPtQHwlB83FC7Qu5KnPHDEZJY/biHm6dLiux8aZ8F6p6qvhHoQE2f
	 Bo88EP4OpGFow==
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] dt-bindings: arm-smmu: Add compatible for Qualcomm
 Seca SoC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
References: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:41:41 +0100
Message-Id: <179630530189.127483.6907180105246851634.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 18:09 +0530, Yadu M G wrote:
> Add qcom,seca-smmu-500 compatible string for the SMMU instances
> in Qualcomm Seca SoC.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> Seca is a Qualcomm automotive SoC.
> 
> The Seca SoC device tree using this compatible will be posted
> separately, once the bindings are in place.
> 

Please slow down and get at least one thing right...

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
