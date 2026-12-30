Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654284;
	b=guOASA3JNOzFg8FJlyygBWEEhCndnqFZwjL78jlP3FuUHcwozR99NtNG5sBWwM01vXXi
	 RnApfK9exaZvVP4qjD8F07NakQPxnvIL+aEuJSC/jYwxIyjEM76eQdEAhNhLNt95oDY37
	 UC9RR9w2XY3aMsTcC3cJEjCfd9HEb6fpindLneC+j6hZgt2ojC+pdB9pOfZ42ofYRBSx8
	 xOCcTg8VsKW42uXzDJXHO/wrN7msiFapSkcMQ6MGSrLigSkHuZsD/CWacx6cXSaoeW9sp
	 WihYzNktWEtqc8eGdHsKtG419SwZRuy1JIVzV4hukDJUb98eLMKudJMEZk1yHERbEZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
	b=zNi/8v7VunR5CfF4MMvrXhYWakmXJ1fki2FWnSOtv6D52ywYwEd/g1ahDLCJApIpNDv4
	 IU2hzwwjqZ86G3bRewxunmDWMBHtFBvWeo9WxMU/XHRhtoNNJbOKVxhztSjoKh61bdMCT
	 vv6sz2v9oVemJwTQ+JITEAvxtoG1WaSVY4h2e51ufG8V9GhJha812AZkXdc4JMAHUjgAo
	 iNgYbfZBATnO8Ms4eIdqItHj/yE/TODO1DmnrQjq53i0tksDbzsPQ80zp9lnBVc7cgaZl
	 R7JP/Pc8mrCI1z09agCDoELO21/pcwAY2Rq47Df5fx6pZo24hdQUlbRk9gitnaL48tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2VCngdD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2960B606A683
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 18:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2960B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2VCngdD
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680ce67bfaaso5240207d50.3
        for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 10:11:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654283; cv=none;
        d=google.com; s=arc-20260327;
        b=EgAsdWiJ65dBLZgAsdH70jOBUKo21Xul8qbvMrTtmMwKqotiiieoz8BpMS4BOX/0sr
         sRPrUDWwXR/4JRvJfG6IaAXOAA+YdG6kvXyP9zq9JafHGLhbk8jVrmeI+CHCPe2EDFqh
         Blu/Rph+bmh+EM6Q3MOvru6HqQ0PDl36uK6P73MJBuQE9xIKJqqeiH7gU26/Q6o1bGgJ
         zRVKwXLTjy8O/gqFUMZCYrm2wurXbKP4QMriNZCVBFI6I7rSVrR9HfDG4C5HncEMMWQs
         Tx0oal3QLRw3rgIGOqDOkRMczmHJbBjShXLGCXApUcrD3b8BIJ0X+oMqa1ESEhm2T9C/
         Tolw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        fh=AlmZsYxNb6xshHRDQ5ewlxAqlTTWqY3URPyOGjocpBs=;
        b=W8CMgj2rZxPwTKIMtL0ejDK9Kvd/ndj/qgJhvDtPAmBjyPAJ1oi4QaZAywfoz1T72w
         RSW87q54Q6fc4PTEuhJV/zv8KwUZEs7VvjBoBbnS0Xpd27KoBNB6jwu81+uKPH8UcFkA
         3vEwtMur93vUZikEyyfnoTGZYPER8kz9GopPMwvAiOylXnTzKLpIf4AtSd3Rj8BRsprE
         JTUaRGlPRKE0+WyJ+f7tT+eS+RW3HwK/FRJ+TlyqIxo0Q+W/C+haSGySgauAuvsJqliS
         FYYtZK9Q7pPpyoUvJbyhLx5tqR/wlic8V1AT22TZoXPIGdR3vIAhcuM1et7rB9Wox4jT
         +7Nw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654283; x=1799259083; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=m2VCngdDw+Y0E9S8nuJOf1cruQcQkx8zQT/fegb3l6BwdpiCzKJRhBZ7ZK/ocS15jj
         17S+0uTuOs32qZX2WqNEnJ/qNRNhw9j8j3CPOZ9JP9XemF4M2W5DbWFEa/wpkfowxOTU
         TMGzydLHl3Fhaznz+2V7dMKTSvLbmOURznHz10hb25QDzJiBOAgCQtyOBIifgrBmgRqY
         gcs0MWm2h95fT/2PT+hywTNT/ltfj/C/oVHR+Ptin54z5mmh7hgTFLylOOtICK/XoPh1
         CUV6tPkNCVcxhEWoZI0Sjcw7/XOBiV7wbPIWnYnGSlvxZyJi+AqBZgPJ7yH/lwzceQFk
         NnDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654283; x=1799259083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJeTYN+6IYvdBvgDupYDvlVLUSYxUX4G50O5iskfXG4=;
        b=u/LNKu4nM8aYIOeuU7ljRXWRX7464UrHWiPy3WQIQ3grJpWGu9BP3sEG/fpOFSL4SC
         0JiuDmxEeWUqvLA7tglK7KQe/zMd8itAxAZmSLqBvHwM+kjPYPVviFO7yOc2KRinavbo
         FUF+oeHGQ2OC0bPZbcmsTaAQTirJURH91yeeyfeTrteVeV4mKtiKJdn3Oo6fKP2vyVoV
         H4yfePqaKnQLcW+5q/tYyE0wiNN6VKKmkG4bXlyomRpcm4k5WKPV0+sC0QBDtGQEgeRm
         /MQcXEm97PiQdG16cmpfD2FGSFDaOpITGXSaMSuf3rRniCZcnNEKhBACRVXeMmdXJxUT
         SPlg==
X-Forwarded-Encrypted: i=1; AL+hErFF34Hix0SzuDEjNa3opyKI8bU25X9ZqLA4OYkh47Wpxaevll2sC4Wxfyi34GW6fet/mTTs0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF4sSGeuozNUkSq9oza8a73ziehDL9OmRKb/+qPIWr2PlFk12Ob
	8DAGUYP/4Na3vkqzb8+oqUhKl6bQLWmjpMawG6IHcn3kSURODKzYRVD/X2XXYjiV57BT6nYcbFj
	kGWhfbhUyr2RuMwya5S7PfR/DuIhMyzI=
X-Gm-Gg: AZFdTZdRJU6LkcrX+PapcKJUZq9PlSTFaAc1ycsc3pAi+w7WzYFpPcR1y9O0RAtGAoG
	fFD/JI6BHh/Lp3EUNOxmBqrUjlqhNU7t+yctbxWLFZfaE7Pp8Fyfa/CwdsRNZEBDccGkgityi6d
	T/yq/m97CU6y33z/OQtR5ucWKRYRVvIGEB9L22yziNctC8AT8JKQnJXqhXmP5iq8F7zwcgpR0VA
	wN9ObCWIS776FhsAHnNwRhwgITLj/vJlIukoqv2S/2HYlfFNUWaCsbh7EOzayM2rz4rqf1V/jP7
	C0wABx5IEf0RkrklTIdhg2TayTSqDqssAtRM3TqAuhNAG7ZAxbf3wwJzdFJNhbXGtOEGHXAzAIB
	8AmiCz3KeQP4Croe9i6VedIcZZlYWAxhheXPzhRZmjdSVBkENJSD3KOg92JC3EpNb4/SOxFYDDm
	fIASY9mBYkt+ec/uPJ3dMJlULk+XsDWCT1JQgbf+4XECJdAZc=
X-Received: by 2002:a05:690e:1c07:b0:682:240a:7680 with SMTP id
 956f58d0204a3-682240a7c71mr6858871d50.35.1798654282991; Wed, 30 Dec 2026
 10:11:22 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com> <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
In-Reply-To: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Wed, 30 Dec 2026 10:11:10 -0800
X-Gm-Features: Aa3M54q54u8IdquEAV_XJv_I3-ngCJaZZfxuDBiLXWD9B_Pndk1th1VdwfhGKAo
Message-ID: <CAPaKu7RYGtvyYGxg6kLhYvLS8THq7b44RqJNcKnS_wJpE_ZW7Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, linux-arm-msm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 7:27=E2=80=AFPM Yijie Yang <yijie.yang@oss.qualcomm=
.com> wrote:
>
>
>
> On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> > When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no
>
> The code doesn't check EL2; the condition is "DSP has iommus and
> firmware lacks GET_RSCTABLE".
When in EL2, kernel manages iommu. But yeah, I will drop the EL2
reference and improve the commit message.

>
> > choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> >
> > Assisted-by: LLM
> > Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> > ---
> >   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
> >   1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu=
/arm/arm-smmu/arm-smmu-qcom.c
> > index 583bd58fc7b5c..3a743ce3d89ce 100644
> > --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> > @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_=
of_match[] __maybe_unused =3D {
> >       { }
> >   };
> >
> > +static const struct of_device_id qcom_smmu_pas_client_of_match[] __may=
be_unused =3D {
> > +     { .compatible =3D "qcom,x1e80100-adsp-pas" },
> > +     { .compatible =3D "qcom,x1e80100-cdsp-pas" },
> > +     { }
> > +};
> > +
> >   static const char * const qcom_smmu_500_tlbival_errata[] =3D {
> >       "qcom,eliza-smmu-500",
> >       "qcom,glymur-smmu-500",
> > @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_=
device *smmu, int idx)
> >
> >   static int qcom_smmu_def_domain_type(struct device *dev)
> >   {
> > -     const struct of_device_id *match =3D
> > -             of_match_device(qcom_smmu_client_of_match, dev);
> > +     if (of_match_device(qcom_smmu_client_of_match, dev))
> > +             return IOMMU_DOMAIN_IDENTITY;
> > +
> > +     if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> > +         !qcom_scm_is_pas_get_rsc_table_available())
>
> Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
> from patch 1? If it's probe ordering, please add a comment.
Also that this driver checks qcom_scm_is_available instead of
qcom_pas_is_available. I will add a comment on both points.


>
> > +             return IOMMU_DOMAIN_IDENTITY;
> >
> > -     return match ? IOMMU_DOMAIN_IDENTITY : 0;
> > +     return 0;
> >   }
> >
> >   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> >
>
> --
> Best Regards,
> Yijie
>
