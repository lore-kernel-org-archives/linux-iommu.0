Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.126.100.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834806;
	b=Ayn55rwsY5J7LoXwEahNgSkgHY79Uc6FpfCA3Ug4zucZlwp5Jr2z9YSaLdProYi+lkVA
	 fU3fboVAOlaGkzmbz7dzhEVpEyRzyuij0ZW1Y5/v8iBkXxLciWtWERX2DW07d6LNB6/zt
	 R2Uyv77urm6wd43Fs3odCpQFDzAMR1ZUHbNIj4rbSYZsceixwvMzwWRTTikyb7NggP8S7
	 oVaYbF5nJgNfr7OusahPaPg3SCSBuMoAP3AP6tyK0Hn26ADOcijlV7BneAU4hoPXIRmp/
	 IFeZ4A1gxPMfTCHQfoNc+1QcDPP5WmezuHyDhy2dPYD8ybmVwiAwI59u8e39HIvJAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=rirR+NqkAiLX+Xj0wRLNJuZwUOT63bDRazqKHZLGuqw=;
	b=eBNJ9+KD5/P7wkkSmMdH8wQ4AsPeVZkAphNRNc+oGNwnMwzTCadlnNxr1s/3aWnSuHRy
	 BlpfTnMltIEvGaH0rHkusXEatxdXclqXujgoRwIhxG70ITr9JDparQROhFA+cvJqtLUs7
	 b0o6gal22vECAFJ8QV6FwQFjtTlClvUxzBepxriWQmKyx+D1Ur+rseuiPhCw9vhHLRs1o
	 +qN2hbKTbsAgxx5oFKsQrxzuleq8Qy0nfwhsHcbOm0iusyBhkU2qsLzNCKydaROa8/7UJ
	 E8ZkqxPHnmfEpKabx7V8Huv/M2npWgu4PxKPBZgwIlmoYmXAM28sh19lje4t8joIMow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dancol.org;
	spf=pass smtp.mailfrom=dancol.org;
	dkim=pass header.d=dancol.org header.i=@dancol.org header.a=rsa-sha256 header.s=x header.b=VBFsigu6;
	arc=none smtp.remote-ip=96.126.100.184
Received: from dancol.org (dancol.org [96.126.100.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1A1606A683
	for <iommu@lists.linux.dev>; Fri,  1 Jan 2027 20:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1A1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dancol.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dancol.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dancol.org header.i=@dancol.org header.a=rsa-sha256 header.s=x header.b=VBFsigu6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=dancol.org;
	s=x; h=Content-Type:MIME-Version:Message-ID:Date:Subject:To:From;
	bh=rirR+NqkAiLX+Xj0wRLNJuZwUOT63bDRazqKHZLGuqw=; b=VBFsigu6O0UyuvOg/s9h4MXyVh
	CvB+nAY/65Pp2uOGwymyJn8BOmKupy8JFZrxkvhIzYesdspRu1DcxLjHf7p0d1V1XtLtfTopHeFRn
	HZ+pR91iCh1jHp67hwDQE01RRBxh5+zi26UoJn8rHw5YXLM0oLY8frHQSsB0S0oFEPtmgvOdb0XDL
	GGGY/Iuz0gPrZzdhbhIhNtXlOs8YKQ6iVQ1CxnpuHW88XSf9uiv7O3mqtvAG51iwvWHz0RJ8SBp+s
	tASZ3yvN/wAGQhbw1OGiAtnhY48u+WkoHnh8E5rU3HI78bEzqoeASr3YwY5xFXxdnekctbNFsntRc
	j+a1sDug==;
Received: from [2603:900b:c400:2d50:fb90:16d:7c2e:15e4] (port=44410 helo=localhost)
	by dancol.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <dancol@dancol.org>)
	id 1xjj6T-00000000G9x-38rp;
	Fri, 01 Jan 2027 15:19:58 -0500
From: Daniel Colascione <dancol@dancol.org>
To: linux-nvme@lists.infradead.org, iommu@lists.linux.dev
Subject: nvme-pci: why are maximum external NVMe transfers so small?
User-Agent: mu4e 1.14.1; emacs 32.0.50
Date: Fri, 01 Jan 2027 15:19:55 -0500
Message-ID: <87jykn3mvo.fsf@dancol.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Why do we limit external NVMe request sizes to worst-case SWIOTLB limits
(something like 256KB) when 1) lots of transfers are page-aligned and so
don't need bounce buffers (we could just bounce head and tail in the
unaligned case?), and 2) we can scatter-gather anyway, in theory
decoupling the maximum segment size from maximum overall transfer size?

I checked nvme-next.
