Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638759;
	b=sNZ3DMMD+W0s6+5zMbAdZ2glIyy48F1WPVWia7uR8haj0JVb3XneRtAjGsosTUB5McJP
	 96EP3tPtmIqATpO8vl/mGFbsvJPQFd5+7/WlTKdyJ4VEGHUMBW4Mv6j6uCnwfjEOxIkUe
	 meAKWY7sf7F0Qw1DRF++gAsyZ6IeUSji9KYro1wFdcSXPRakfet2PWqU1mUVSKyrt3c1t
	 NqDM8bpsNlyMmkK/9yh1agAx6zqWsyQH1YNf2IbIedYTrUQCybB4Sed7xvKpoKdgG7dvO
	 yH8qv4fdQVNx9Q4i+x2VguQxxd9jtFX65ZQkE+Xdm1nFncgqHuzd2ERreFlkkT00BaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638759;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=I7eEaNtc4p6vwRZ6yj5VR6susOfFJQFvXIcKUnXRwqw=;
	b=HR7ZcFjoht+rg5EQwyJSnPoufkg0aLwmNKDoe0lNlU5DLOvDFMDwQiNHDx1Y63pJsyiR
	 eRQbOe27U9AKhev/zCM+G0+LYPcabrhkQEvK6/1LUghbhyhGjxqYfAZR5+JUqz6+v/E10
	 /+2lA6rf6AOTPvYML/82daZPzjkXGucYWPObfrKju5r9GpcY6K9eY48urJSysqJzKLALN
	 f7xyMB7fgK1grYk/4AKQUy1n+bR2CbyxAb3WqHckvOx0QAfNapgfbnf5O0Ihz4dLrLoSI
	 K5B4trPiu87Y3TqiURJLwUGsCOKPCpG7ABUmDkarnYN4wZRHd7PQIKQsotZJ+f/5ZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=P5tyc3Vc;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5185D606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 10:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5185D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=P5tyc3Vc
DKIM2-Signature:  i=1; m=1; t=1796638756;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
 d=web.de;
 s=s29768273:rsa-sha256:feRLMt6FoztH9dDLB3MoK56okGg5
   unBnxRucMb/XqJ00QoKIfZ9G6RGAYc11SiLJkESTRvSt8Xsv2X1Udz6P2STu2RrLscMwkrui99P
   oqBkUREHAwzuDSHM/z0az7MDyRG7tmjZy0WFv4hbxuB8oFJ0OoOA4Uh2Rl2b92xbvFusNzGIvQA
   ZNKB0GNjWhj4QXQoYAGB5bphaf6hlhgxCqqj1cD2O4QYIzyC4tses/wzk6pwapcMtq85+Jxm8s5
   4xg4YMgrtf0rEiNwLu/YHMsI+Ek3uw9W2MhEjh9cofE+4TzDzAqFfGhhBImqSL7tC6SAKevsuvA
   lPfkIrVHPpjMyw==;
Message-Instance:  m=1;
 h=sha256:
   T99uxnWkeFdAw5acWT9XJFJCZHmvrz5ffRB4TWLpPkw=:
   ZHRZvmuMcoDMDVnxfIEm7C4DGxWJVMiszx7XeiCvzy0=,
  sha512:
   fcPZwC80L5QuXHng84BqS8FvsIPbyqkkA5dQLabFgOSN3GvY14im8STh2pwihtpx6OzDip++rf3M4euex+LpgQ==:
   82BOwsvuPWIZLDoS3PWobqlUV6xZGx3m5VM/bUmQas+JRotZpHM650LbkX5C+poRnh2EHvKfyM1BuWRDj04JJg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796638740; x=1797243540; i=markus.elfring@web.de;
	bh=I7eEaNtc4p6vwRZ6yj5VR6susOfFJQFvXIcKUnXRwqw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=P5tyc3Vc4hWRaBBPBPmbXWvq/O/9iF76Mp3QwfroqBqFHgolUIjMO+WuTk5VDMOq
	 llXOjme0uk9B/C2UsQTTO+7CblxIVQx2m/INGSTIXbPACdPbixdvTJBOFAKtkw1Ya
	 n+AlV4lH/hC30C+5cOuRoyVmZqWEWRsIjnCFRsiWQvxFOtIy7p832QVkeksSJ5H1M
	 /qdfWF2P5DjnGO0NThl0+sprKnBk8gZ4d3gs8JmyiD+p0T0C2VrDq42DVDk7GOZGy
	 mEK41zaWYvUgQoL7yc3zQo4l83UENGYqsQvlaEgzvzzwU+bmUgcjkm75CM8Sv4Niq
	 kSE+1StPYt+MH9whdQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M6YJ1-1xYb411EWf-00BjjJ; Mon, 07
 Dec 2026 11:19:00 +0100
Message-ID: <44c8f63a-f058-4078-82df-f3cdbf5514b0@web.de>
Date: Mon, 7 Dec 2026 11:18:56 +0100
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
To: Lu Baolu <baolu.lu@linux.intel.com>, iommu@lists.linux.dev,
 =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
 Kevin Tian <kevin.tian@intel.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
 Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, Elkin Cruz <elkin@google.com>,
 Runyu Xiao <runyu.xiao@seu.edu.cn>
References: <20261207063418.2193300-5-baolu.lu@linux.intel.com>
Subject: Re: [PATCH 4/7] iommu/vt-d: Serialize SVA unbind teardown with
 intel_mm_release()
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261207063418.2193300-5-baolu.lu@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:8rFd6nAj7yZ3U71BCC3vtaOeBQXF+IC0zpeNJJ2dfoLENRPH2fu
 OMGuBgsVNrkLQekXMPikxLesBe27Gx8n2HTihmfVgYDvhGWzWhweV74gl3fAjmce1Hqdw40
 e0MmvER4qniXcJMCdALBpD634LHp1CDcmFrhpHiWGyieRfQULx2ZjyMVi6Ep015iiahafRs
 4wXJAseiSaM0ob1NB8/lw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gKK6N5ZwBx0=;B4vs9cn4IqVtqqqGT3P43kEHqWn
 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

=E2=80=A6
> +++ b/drivers/iommu/intel/iommu.c
> @@ -3699,6 +3699,16 @@ static int blocking_domain_set_dev_pasid(struct i=
ommu_domain *domain,
>  {
>  	struct device_domain_info *info =3D dev_iommu_priv_get(dev);
> =20
> +	if (old && old->type =3D=3D IOMMU_DOMAIN_SVA) {
> +		struct dmar_domain *dmar_domain =3D to_dmar_domain(old);
> +		unsigned long flags;
> +
> +		/* intel_mm_release() must not return before invalidation. */
> +		spin_lock_irqsave(&dmar_domain->lock, flags);
> +		intel_pasid_tear_down_entry(info->iommu, dev, pasid, true);
> +		spin_unlock_irqrestore(&dmar_domain->lock, flags);
> +	}
> +
>  	intel_pasid_tear_down_entry(info->iommu, dev, pasid, false);
=E2=80=A6

Under which circumstances would you become interested to apply a statement
like =E2=80=9Cguard(spinlock_irqsave)(&dmar_domain->lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#=
L642-L645

Regards,
Markus
