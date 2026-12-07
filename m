Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680021;
	b=XHs/4XwfA4wJW6Mu7tkEyo/EnB2ywdYchH1albiEFyfEQpXJuXeyngL6a1A+ixtF5rY4
	 6XhFRKWkaT5U+/9QDtfvhfNZtHqeHYdgADXzzj2Lb4lohYTadJpNXQ9fuRb6MkRYxHUgR
	 q6cO9Sg8i1zIEvGWAQMDQJZ29HuIiXy7jqC12OguSyipFJh7ZxZskCguibeffXJ+u+3u4
	 oFvLx+uoDaq6av389R5GNxlduIuRd340QA/u3FU+tiLjtUhYvVnO97cvQB4J4fFIR2adJ
	 inTtLnGOEMLyY/ulyGGCtSlYYP0To55wRimjcfChyyN34XC1mBRajczGx8pyZlR/Etg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
	b=ypBjXSXrDnPuzWAXsxdl9g+NtPBx471bElc8QAsIKzVxVTc0VLSU/36xS2IXOu5HXy+T
	 EKv21UcR4aOYqPm5gavUBOCvDuKDdQoYeKGlLSQOFPQTl79hmMxTPecRx4Y+Rb4TfZj71
	 F8hhBdjIg/nhrLqttc0ZBNwvUnMiga84LhkMKuMc6iJtjWj4lS1UwYWry1DWDbwEH0HUt
	 xCYJCBvgjNJGQInosttIYMY2GOBxOi88dB0BXaVi/FCyFm9/HvEAXREIVAn6GEQKYo361
	 F+tkd6jVBENqlOaQFRD0UoHSX7fCCw6/isVKZNC6ckoGva4Bqw4g8IrmHCFqbhut/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJqsvOsW;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C33D606A69C
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 21:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C33D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJqsvOsW
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so712432b3a.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680020; x=1797284820; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=cJqsvOsWLHwmXBX4tmkL77f98MXvzlVG1tBMd7DGaXo0EsSmX+AghIXE836rUWcGtj
         c5FslkrKnS3qRGk8XgzsVrTEltqIX6qBb6vm7HDL/rcSxTBJF65umAXXuxBUDyLLDmVD
         6YK4xLDiv/Jel+qwP/BPvUBU4vJUQJAHn5P+vkKyLiRTDcGfBG8uJF6x+sVs6UwXsEoh
         rG35CQHleCP/CZWAwiheFHCMb9d9T5fp2VGpeJzv3IFzON6UQ2MgS7m8Th0+cdRzSgnL
         ZzFgAs8WpIb3qsTbdxhsKcjk8kOWTykA6u6Vde1pbxEaOiXWYf9n/DGrRv//GoFn7TJG
         dwgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680020; x=1797284820;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6dtIi6Fg68jq/qNVWdzJm/8/9ltrf3LFh2vaG7mNjrE=;
        b=At4EqO58QvR0VpsQvvMvlfGCBlM+fB6ZOj5ror22GnZ2BefvuxquEYk29NSA5fkHLg
         whFRZNEN0AcH4HjajE6XPT2e1hd6zw6KpMPKc7g4HWBMzoD6lvjwgWyDcSZVJX4RIPeD
         qR9m1Rx0wLENxzzghajvdys32XTYY+gODesXXfauzu89or74wh3HRkwDKV6PyQstD8qM
         dhfro8t4RV1BJ8yt7zH2A8TEf1U1NTeab9eXSWSDZYsCXrTOivkjRBJHbBDr5UQrTd9s
         yloMHBZ0uOzb+tfmwg411DIJXMYbFR/d3vAr/luO8DwgLIVhVsvAs/VBJFtni7cuUmn2
         oVEw==
X-Forwarded-Encrypted: i=1; AL+hErE6B9Lcq+iQoPuJdQ+sUgsn8DEMnkUmDGf7wxB33e9tF9oC4989+PfgLp/5ZUPaLcLCjuLqDA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVKh7YCYa2753mbvcFNfEJ323uguiFWJpm2EWijQLhBavrs/Jv
	t/LKTUKEj2PjNJn530ziMcMYrk9KTVOew63diFu5LPgeDC97kTL03r5q
X-Gm-Gg: AZFdTZea8/1PNkTA/VADzfa8PGsWXG6OQH0RalT6p9TqF5AZRvqFcu5TlNpyRUYEizj
	RIBM1fQ+8ss30SChHi/Ekmy2XNSquac550IjYVvDhe9rEj2EkHMK7HEhv+LILXNMNX8YvOKRq83
	Ag9m6AcfE7tLBqyX4fNJYy5VP58ItlsjkjA00akXr/mtugzTEpvlueOXvEeyswpsDsvgu65+vEb
	iwXcGJ1aE+MQm9kdc3X9p6NE4CX+pW5gsHdzz23EqdyuTW9dWIoPkC0/Nyo5peAe5dA3jmky/aO
	S4E/bKErOIu6BzBiAKa9ID2+uSiS6arP2ZOdrgz77r0cy2Xoc1PBtrSjyG456B+RuIBeyOzplke
	AcWpJEWGHWoIKUHnXXpdAsQDQP1hkOBW+gF+vIMU+ffGbt4Ne7B0bMhmhyCbChXt2pj3n1eZ17V
	Dw1SdkxXtKmy4PKYA41ZXpYywSG8qPcon6v9o0BzWW3nL9XQmU4hn0dTMFIreRgdkC837q8KrAx
	GwSDN5MkR2FoIfrB5q6N4N+Q9snu9Y1wEYr8ZtrjAM+8azk73GZRwOzVdymWT/4hAdCFxsXnVuQ
	fAghibkJ2JC+Tr4plvUHXUhUk/QJwyk4DXvI6tj35evLb9ViAFJsNYJpT7iFWvkFGEkXpHDuqCs
	yA/EfBgM41wjxNJdZNLhFjtDHQWABC170vg==
X-Received: by 2002:a17:90b:4490:b0:3ac:7556:8eed with SMTP id 98e67ed59e1d1-3b5e0626070mr10387798a91.44.1796680020498;
        Mon, 07 Dec 2026 13:47:00 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm3185690b3a.11.2026.12.07.13.46.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:46:59 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:46:59 +0000
Message-Id: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <gregkh@linuxfoundation.org>, <kuba@kernel.org>, <bhelgaas@google.com>,
 <robin.murphy@arm.com>, <saeedm@nvidia.com>, <leonro@nvidia.com>,
 <tariqt@nvidia.com>, <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
In-Reply-To: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 7, 2026 at 1:21 PM Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> This looks interesting, but does bpf really have to have this
> disgusting pattern where you have typeless initializers?
>
> It's not the 80's any more. We use proper types. Why can't bpf structs do it?
>
> Having to cast to 'void *' is a sign o fa design problem. Could
> whatever design that forces this be improved on?

tbh that 'void *' cast wasn't on my radar as something to fix,
since the verifier does full type check of bpf prog args vs what struct-ops
declares as an interface in the kernel, so compiler cast like 'void *'
are there just to shut up C compiler.

The underlying reason for the cast is now historical.

BPF ISA used to have 5 args max, but struct-ops needed 6+ args,
so bpf trampoline saves all args on the stack and bpf prog gets
a pointer to them.

So BPF_PROG() macro hides it from humans, but not from the compiler.

  int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

is really

  int igb_poll(unsigned long long *ctx)
  {
          return ____igb_poll(ctx, ctx[0], ctx[1]);
  }

and igb_poll() doesn't match .poll in struct bpf_nic_ops. Hence the cast.

As a stopgap we can add a macro like 

  #define BPF_NIC_OP(name, args...)                                     \
  __prog_##name(unsigned long long *ctx) asm(#name);                    \
  typeof(__prog_##name(0)) name(args);                                  \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args);                          \
  typeof(__prog_##name(0)) __prog_##name(unsigned long long *ctx)       \
  {                                                                     \
          _Pragma("GCC diagnostic push")                                \
          _Pragma("GCC diagnostic ignored \"-Wint-conversion\"")        \
          return ____##name(___bpf_ctx_cast(args));                     \
          _Pragma("GCC diagnostic pop")                                 \
  }                                                                     \
  static __always_inline typeof(__prog_##name(0))                       \
  ____##name(unsigned long long *ctx, ##args)


and the casts will be gone:

  -int BPF_PROG(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)
  +int BPF_NIC_OP(igb_poll, struct bpf_nic *nic, struct bpf_nic_poll *poll)

  -       .poll           = (void *)igb_poll,
  +       .poll           = igb_poll,

but I suspect you won't like it and I don't like it either.

Now BPF has support for 6+ arguments. So both bpf trampoline and
struct_ops can be redesigned to pass arguments in a natural way.
Then the prog will be a normal C function without macros and casts:

  SEC("struct_ops")
  int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)

This might improve performance too, since copy to stack
will be gone and the cost of bpf trampoline and calling from
kernel into bpf via struct-ops will be lower.

I'll start on that. That was a good nudge.

