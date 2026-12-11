Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033177;
	b=zf59Im8i0iCp79gzZn5EpbuQhL1old0QuxcWZ49n3iNfFxhn4XbXK64lgfoX7bzzo8t2
	 GlxBHXjW6D/vGV/rUHrT3NA/hWNGyzkTgclvN47+irxxW8DyrRjIjD0xHtfC2OsJongLc
	 TWZa4wuKyXganBMUSb3CZa/Wyb4Z2v3lW8WHpvvM7cPx1WhUncWuC2h1i69DeaZ6bZwMW
	 km08BUxiKK8Ajhtn6bFqunmAGslGvgQUJQNvQ8qBkb6TiDq+/hNaYLMmBs8N2o3Oa8kq6
	 01NKXjbx042QmBXDXsBj5gfBzJ5n8gE+Tng7E7WbnqSOyqt+jqzD+rXzH438rHOr+Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033177;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=u8Phiv6LyoG1358W1g0yQCng+U512O7LhI1rMrjK8/4=;
	b=OrLKGSK2Q/3xf/sIXHipAYt+z7jf6bEvXPKG7UFHy3FkybFSkAdd8NCvM7cvs9FzFqSX
	 szCQeazATbLpYVA5HsEOiRu+l1+74kciWF3/4NHPVIyZkaPtcbO4hN8VRPllY001DchUi
	 0txQRyHIT2uvxc4hJAde0eO7De2Bc3grC7X84lv11Tzq2F+wMDQZTjw0qw5qsK0WgrzlC
	 0m0/QwtygrTnlok2AeSvEI9IiyO3uqsMPuM28g9o/aawxzGcbqKhowJPdLuuYFKenw65C
	 /SWbixiMSZkQyujGZITfAMPbQCZ5UwbMeBPyBB5Il6ER5iCIT5I2cpOiL/Dx9avrc/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bVhiwAjk;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5B0606A32F;
	Fri, 11 Dec 2026 23:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5B0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bVhiwAjk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=u8Phiv6LyoG1358W1g0yQCng+U512O7LhI1rMrjK8/4=; b=bVhiwAjk35WTm+eZPgHU5e/NBd
	mCXPcJWf7umkGdtgrIaRudnoFL52VzeSJUtma60Fv0jLQmtpW5oeyj1st4cWXsTZAzH7iXp11fMU5
	7cFVmijHKV4UBN8h3cTHh7ggvzmvIfkbSCoOZZXy2T+YM9YuAhW/B628RxvSoVtanOVA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcAPz-004hGB-QM; Sat, 12 Dec 2026 00:52:51 +0100
Date: Sat, 12 Dec 2026 00:52:51 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org, kuba@kernel.org, bhelgaas@google.com,
	robin.murphy@arm.com, saeedm@nvidia.com, leonro@nvidia.com,
	tariqt@nvidia.com, mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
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
In-Reply-To: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>

On Mon, Dec 07, 2026 at 08:58:46PM +0000, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> The goal is a more secure kernel. Most bugs in a NIC driver should no
> longer crash the kernel or corrupt its memory.

Do NICs actually crash the kernel or corrupt its memory? You say there
have been a large number of fixes to drivers, but how many of them are
memory issues? Driver writers tend to get that right, because it
generally works, or it fails very quickly in obvious ways. Moving
frames around is the boring bit which just works.

I expect the majority of bugs are in the rest of the code, the bits
not actually dealing with frames. How do you plan to handle that in
BPF?

How do you plan to control the medium? Are you going to add a BPF
binding to phylink?

Driver writers always get flow control wrong. The bugs don't cause
crashes, the hardware just does not work as expected, the wrong
packets get dropped on overflow conditions. How will BPF help with
that?

How do you plan to interface to ethtool?

    Andrew

