Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413621;
	b=kmlc/eQIR2IhcBYZ4Hn9lVMFEcPaJKWPaANGT3OSpOoWQx3DDSQMjc+bZY4n8+BK2CRn
	 u8gVXCoD23C5MGHldNPxjE9i22768o/D1ioQ0TiJjGacHHulESRBx8N+0mRmich6PLi4Y
	 vlqNU82t1rNQxtho83cFzxWM2rVRUqEKnuix1QqcmdjEBN0XP0hP8Hw2Af7CHUFCA1BaR
	 cewquSRQdCKnUATIaoJNpHv4B7s9T0EY7ny5KwOLSds0sB4bptUqAqI1Nb+eynMwjI+uP
	 dglV+kz7Jg8DmlKbXjPPBWEv6+s8FGZoczOKgoRefjgKdWskXrZLPBLeowPwz6zEfqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
	b=1wVN1M9y4tF9uJQ8fOOFsua8+zDgCJC9AVyl6ITOlYsHrT+ob5OJDq0pTyebXLpIKZNy
	 rhUfOwy1uEsbgEE0yW6mDWew+a/6cufK4ZzM/VA5qO3l089X1XHVr8Z6OCw2d3kaggNWI
	 7JJZPwBJNpJB1vG857JXYK1pK4qw3Kd+nQa+En1hMyluF+0Yqn7myWtAj4x7SnO3yuvLp
	 9d1B5P0wVPC9a2xNMNtvLbWkjpZBttVoyfKMcC6CUIvLhTaJpg7luk3Or9muWJTqGU+Od
	 EVjhsxVAfwgYmchAxVT2JfdSVZQ6l5ZSWUlgBZ9Jx8bRnZburW0bTPMKqgFbSyhuvFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=bvoX5uGC;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC97606A326
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FC97606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=bvoX5uGC
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1991505a12.0
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 01:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797413618; x=1798018418; darn=lists.linux.dev;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=bvoX5uGCD6+RkWWPjkuTuR6tAlBXl1x/bbpt2VALxd46fGLVRvBJlW4zgy2YUlPfvt
         l2oUYjkBjN31BU6Xx95oM6f5SY/eu0tRqvK8Q5O9sxIHvYn9VsirvHyRs3ZzW6LEdX4o
         0UpyRl+4Opcnr6zfOjat3xHVuBhxlrcJS51FSkCNbT0yx7y4BceNwK37Km4wtaWcyhW1
         OJsu6ldzjTRGL6gKecH0DO9Y6zRJ1sjlIBJlkI++xp5i7SGOsCjW4H03gBh3VC9b8R59
         8UGiXFYMmJb6U0efW5qPa5K3+Dhoz72/loIcqUixEt6+BVUsmV3OU/vraES/VSAUdED/
         QVDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413618; x=1798018418;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=BQDX3Kxa9bu8aM9XBsqV2QS8jHE7sBabOzOZ4m7VceSEgJKHgsuSFxhvmqNNpvZwN+
         /WU77TKPSAPrIQGT1eosj/SbXdjHT3vBxM2k+Pxno1sofJNQkGMCs/B3ZUBTQ0ZU28MQ
         CoJmm8a2D8jhn1yT1gUPNoSirtLZUgYtL6ZgxTeV6O/YZOaoYDPZvhFsacgSf+Un373h
         +XO0qMDYPO5Tsn6yQgsgMxcyKB55YdNZzRqkumtm9nAgpT6Y9Nh1rTA8zx43NSQZz4Ce
         fnzJJLXVDfD5Mnek6Vnw8dvrdsSw5lrR7xvMxAsKgrRp9TlwQWZK6lGMJJzDUTbjSQso
         x0nQ==
X-Forwarded-Encrypted: i=1; AL+hErEDMula9PeGbU41cr6g4YPfc2XU4/mdpvoecPSJ1OaArwjzOi0WXMzi7xjMhelbE0oPLs4DJg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqdXx3L6IZWlgD2s5vnNa/w8O7YFQVyK6v+7HkTQ4VxG1kn3aX
	E6wzazlscneDXbhkbpb7nUjbb3/Y8QK/q6Pk7dV3N4V3QtBQrcNk3d4y0VFK/Ooj1QA=
X-Gm-Gg: AZFdTZc1qDTqX/AEJlaJU7nnzagZDYkThAkysvdNiQAjDpOiTXJMV6LoG7dfdLHqCNR
	EwTE7xuyhQ9QulXEdS+FZRWW7DGee4occQE2wSPR2wKrPmgNgKpy80pb8VUPUb1c4KJbVilXYsK
	vt0a65jZVEA7VttGcZa6awRtvNyMeiTrDmhGLXMMIUEeW7M2jWIWZhQmQDHs8j6y96nWLdEaG8m
	6w5zEbNoRJWw+Uj3Y+zMdHbJku4qa0y27nllgnHyH7n1bXQ3xbIhKeZbmDtdfp4qijDT6P9Htp9
	/SIi6DwmdntNEVBOJWSCWsN7yG5A04q7EN8MZK48x4fAq8oqcf0c5saVDgNxsUzWIr4SNiOeCNK
	8wMdLy3h7YGAfqNiC+A0Bx/pjEbhVsIDr9mocLjfBMvj76CtDBUdj7pMWlrXcLQZ+yujGWg0QBC
	82O6zACWohqxK490hAgDsdWwltGpMTEGPjzpSggoM9kd4GeETl4Ci8i8z62Cr8vXBR705TfQ3rG
	lxEpnx81Pl04+5TtTchbFAChtstZXkNXTo0VbAUpZs26Bkbd6GModnZg7mtVKvixOeYDBw/YCt0
	LrVX/cYlW5KJ5fj3MLWce5Kx7ExmHj+oZC2n90GwxmtDmFJ/fOTMCl+i7uRHl5FYtOxVgLkXUMr
	SR699UoWNcufnxnCc8yE=
X-Received: by 2002:a05:6402:c4c9:10b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c92f210fefmr1080968a12.4.1797413618693;
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm531922a12.27.2026.12.16.01.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:33:37 +0100
Message-Id: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, =?utf-8?q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
In-Reply-To: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>

Hi Konrad,

On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
> On 12/16/26 10:03 AM, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>
>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, =
GPU,
>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU =
v1
>
> [...]
>
>
>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>> for this platform lately :(
>>>
>>> Quick self-update: tried with this diff that I made a while ago and it
>>> works much much better! When starting up kmscube there's still a hang
>>> but after it works.
>>=20
>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> that's the parent) is what's making it work (with that initial hang, but
>> still)!
>>=20
>> Dmitry, any clue what a proper fix would be?
>
> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
> gdsc vote on that (also on a4xx, but not on a5xx onwards)

gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
Dmitry's patches, so it should already be on when required.

And oxilicx has set the parent to oxili(gx), so that one should also be
on then.

Then I'm thinking about gdsc flags but I don't see any reference in
downstream to any flag that should be different. I think I've seen
patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
sure...

Regards
Luca
