Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154818;
	b=ef4vsP8k9xYqZ5nHIa822FZq+2eoa1oarUInT0yZoqDM7B8FV7ypSxvSzYGE/npi44vr
	 gdX6iJ4ExgO3kZYfbFyhPQM/F2ee7QOvzZaFvvTFQ3/l054SU3lrPfg9BMZsLqoQAhk75
	 1vL4I2LBDZpcLzyV/qO5C8+vXvmBuwfXyEuN+xksDfGbRqduv/EGuQ/seBmMhm4c+wSCW
	 fTfOc1w2PNEJZx4k08a7UjZ9Ui6Wd+PxRV2ble3o4n3xQWDsueF06pUIUXOqTsshA5HfT
	 XVPf5JpbFz4gpbrMnLtxhd5avSiS4Kj8s+1HURAmhl7vvNgTs+BqHjKL3IckNgdL1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154818;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=AWl6ACkSj05l5MEg0jtTSYjuTg79an65OhuyLh30oI4=;
	b=H/YUcgAqoVlNGn7RxEnNuKNkm55DvLJWGp/8PKZeLA1Wr+egsl+LZi4z5V0v0h+Cf7HV
	 xW/FxPNu0Gh8e8lW/yez4RvUUh+YZ3+cZY7O7Kp26NddezhCQlPtS8pK7OPcntrgmbstE
	 GPHJ2uScY8Mmy4IlDjNf6VSDXzmuNtdKTw0JjMW7VAwowekolLLCtdtxORQLV4DFuEclH
	 VWz2gyzrAcuJvCFxzuVJnMOny8h9bFlVjIa/c2NSN+GXgGMw+m9CTHZsma7evFdvDBSfX
	 nFgSDI9fXsu8aZrwcvhuCvWGSaV3H6w4MiErVmssxru/lZT6LwoWzNfav+Lv2NWMczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=plushkava.net;
	spf=pass smtp.mailfrom=plushkava.net;
	dkim=pass header.d=plushkava.net header.i=@plushkava.net header.a=rsa-sha256 header.s=fm1 header.b=n+3O4Qzz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kM7q5VtS;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0AE606A31A
	for <netfilter@vger.kernel.org>; Tue,  1 Dec 2026 19:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=plushkava.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=plushkava.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=plushkava.net header.i=@plushkava.net header.a=rsa-sha256 header.s=fm1 header.b=n+3O4Qzz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kM7q5VtS
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6527514001CC
	for <netfilter@vger.kernel.org>; Tue,  1 Dec 2026 14:53:36 -0500 (EST)
Received: from ams-imap-01 ([10.64.2.21])
  by ams-compute-01.internal (MEProxy); Tue, 01 Dec 2026 14:53:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=plushkava.net;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796154815;
	 x=1796241215; bh=AWl6ACkSj05l5MEg0jtTSYjuTg79an65OhuyLh30oI4=; b=
	n+3O4QzzCFXu7V8f2YTeefeCNhj6YzxNvd1oMk3H9nksvF1QnCasB/Ho1bgEu6YD
	/Oz+DFEZkkJ2BkleA/P/vqZBAJbQZgeqE7/y6zEq1RF29XHLJG3BfmgpBXmr/f2p
	1Tq8MWphbs309GBj2Y9NlHvNGI6C8nSbJVxGB0X97gluwHy6tWK4ermz2kXcpYSH
	TNM/ceQtVBwYSI+qS6ugkE3G/OOjsklS4+GP7qpC5Jok+xIjce7kSFKcO8igC2+c
	HED+uqz4cNkhFJx8KL1qIdvWN0ULO+r8CwtBuYUhFCy4d7hxde9GJxvcFPgAQSn9
	jI6FWd8fSgTatPJ42Q9Q2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796154815; x=1796241215; bh=A
	Wl6ACkSj05l5MEg0jtTSYjuTg79an65OhuyLh30oI4=; b=kM7q5VtS/LIxs5u4w
	G+na6Vy8NK65m/OCdStkdHs/LGxIRPUmbkAi5j3fHud9wa2+hVgsMn2MYRGbFfno
	+BhJuFMVQh97YYzWFP62bpmfj4nM+bKm2mAZHA2oxul/H5uhhA9o2NIad0xugYlE
	tvOvf18URQw5WLtYIhV1PKowm6Euj/6C8w5fdgiN/KXFkXAk7KZ5zNUfIjfjwRAx
	L1DlwnbaVf3vu/udAks/YBD2RT3pxaKSXhC2x7gtb6Zkxy6FYxnyjhq1e8d4Nd7m
	UfQjbRCj1di340SgXq+03VBV54VWqhbvtQqNvuQN7y5xva3QtK1W37t1ymtTKZSL
	g+0YQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=plushkava.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796154815; d=plushkava.net;
	mf=PGtmbUBwbHVzaGthdmEubmV0Pg==;
	rt=PG5ldGZpbHRlckB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:m4S2PTlHb6sj2jzCCSvAgCCD807Nbd9F9hnwKPyW8kUd6DE
	DLgFNuZZ93uKZUKzdgQBU4GJ/8sedrMQKd3+UD6lxwIFYSuLm5DBconiOs3y2m39
	NOQgFytKm35eRXKHVmV1U6NVflUYPu66WPSPo+gmvNos93ELf8UAi7Tbq+eNSAyl
	jyM6I0Zbjhl6Jxwo4sbte6NEXXJZdc+qXAN9QTEUtluuuLfu4reacrZjSkfQywXK
	XrkRpA16cBkpyW808xZYTaVrFcMxtnmHv3DY2UDiiiX4TxyqHSAP6c8nL4BtSL0v
	wQaZvPpw+sFE2aZNoS7fruFWQxS6/gfcSF/If0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PztBtClZ35RsP8npI5U9iY33HFUgj5/lobkpq6W2x8c=:rIz/ymoXSpJH2CtIa6Xr0ULG9jYtxa/prbuDz3PWwiQ=;
X-ME-Sender: <xms:viUPa9u4DOMGXLvhWssBTvEwQ9nhD2sc63i3YqUta1tEDErP8L0Zvw>
    <xme:viUPaxRL8kkNWCAjjAK1xs5t0yza9rKL97oyRn-bsrSNqSw2nnvNI89QEs_AWHiiD
    FKuyKPEpeZeJjh1B8KzmEfxGaeNQdd2BL_NMDgFsXxqsMxR3D5Zcw>
X-ME-Proxy-Cause: dmFkZTGyKGkZyAU1JHFLuWFfLNU7ExHuKRIm9YoGn345bsbOKbT7vdcgKa2B838ZGEbXnq
    6EXh5VHptozBJ1Mr92FitQ4qhqB3zjFtMY3pR/Apw2dBjmP9xUJZ3qlg5YiEgYGsPpfwhX
    NCKkfOjOUqoPuZoZc1ZVJJpbnSHYoQwnQtW6G8WL+SGSdqiNE8uqWoIlMuXfRHplw7vX/b
    Sj+a3ikMQf3PmfIeiZ/T4JX1dlC9aOgZiuaNVsG0ruvU0glXHT6iBE/kSBgUwZRiiDbrPs
    iK/+ekAkV+Sm15likCbc48Jy/pDC+KH2z8nWxMYb+5kCQ0WuVTun54Sv5PyROOomlxePYt
    uhnhoUG+sfQy19b1UT1UX9y/U4lAOqLyVGzbN5vj9F52aS4KSQwFJkZircEmKyLMYLUBQz
    RlWwuPuOAU/2fiGjWl6rqxTe210mZuA3y3ipm5KbdeaUTv+ojVkUSKCpN0EhpQ1OTbgDDR
    tDQ1M+EWdZpjvKlJv6cgO4Kk8+iunt806INkFKC9wSX+09X0OYHLl+1Ee4gxxKyqMNwF1o
    o7ECe3BMNlBPtif8EE7NIqeXOsaFJTf+xzwpTGo/5da6N8eYsIFtRz8T1SQazKy7wx68tl
    t3Mz+sXNvVhGrw/X9tQuwuAOl3HLQquHCimntx4DJ+wWiYrdQzQtIDDVP2Gw
X-ME-Proxy: <xmx:viUPaweIZbmPiSd5bKV0wbQ31GIMyMZ9_-urtR1-GRFl_Gjd-Fu0KQ>
    <xmx:viUPayK2Wgne2jeab4oIMv7lAeUyI6rEKM1KzA-xpeP5Z6Spt2MoNA>
    <xmx:viUPa-YNv3-U-uSw-NmN-zpB0V_NRzlqu4blyroBmkPn9JJhpYY4MA>
    <xmx:viUPa9t7iBBZ4xOE0bumB8BtQT-ih899PZMGtSd3iroPSCHuT_maoA>
    <xmx:vyUPa-wZkR-EVhibqOP6dtmO2q9_FCqT0aXVolaZZtm3HZKfqF_J4lvF>
Feedback-ID: i2431475f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 45B42FA0090; Tue,  1 Dec 2026 14:53:34 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: netfilter@vger.kernel.org
List-Id: <netfilter.vger.kernel.org>
List-Post: <mailto:netfilter@vger.kernel.org>
List-Help: <mailto:netfilter+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJs47dtPveSR
Date: Tue, 01 Dec 2026 19:53:13 +0000
From: "Kerin Millar" <kfm@plushkava.net>
To: netfilter@vger.kernel.org
Message-Id: <2a002589-a714-43ba-9c98-79e4eec2374a@app.fastmail.com>
In-Reply-To: <5e65c891-1720-4333-8387-f2903356b27b@gmch.uk>
References: <5e65c891-1720-4333-8387-f2903356b27b@gmch.uk>
Subject: Re: Catch-all or Default for vmap (et al)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, 1 Dec 2026, at 4:09 PM, Chris Hall wrote:
> Is there a Catch-all or Default for vmap (et al) ?
>
> By experiment (nft -c ...) I find that:
>
> add rule  ip MAIN FwdFilter iifname vmap {
>    $Black_ifn       : jump FromBlackFilter,
>    $Red_ifn         : jump FromRedFilter,
>    $Purple_ifn      : jump FromPurpleFilter,
>    $lo_ifn          : jump FromSelfFilter,
>    *                : goto ifnDrop,
> }
>
> is an acceptable vmap.
>
> I'm assuming/hoping the effect of the '*' is to match anything not 
> otherwise matched...

Correct, as of nftables 0.9.9 and Linux 5.13.

>
> ...however I cannot find anything in the man-page which mentions this 
> (arguably) useful facility...

Indeed, it remains undocumented.

--
Kerin Millar
