Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.218.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141408;
	b=LKlZ/5qINUozVdjKLre0vszbWUt+EpJ6jXmcf4qcNdqd5QEVab8UfJvVpCMEY25A7Fs/
	 VC9MxT8Zadpo4GjgQLV7zSCNxFWkVQP65/pOOnbeDCcAo3cGd37wTVRvv37v5SHDejAmJ
	 Z2lQ7gGKISbxf/+i4upYD2Jii48zzjNfQM+9aDjngUkjlLbfhu8x+AW65+5ir4EhXXivq
	 MV2s3SghndjrDnBX8it4I2Z2VkIRbMwhxGb355Jt2ZYydikQ+xjqILZoCfuknPjK83ybl
	 p2zPgf8u+INZ0mw12aSaDCUgzEDxLZvlM/rM0G5u8g+4xUW4ck8Jl4+KJN6U/8VuPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141408;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Robust-Drop:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:From:To:Subject:Content-Type:
	 Content-Transfer-Encoding:X-AuthUser;
	bh=WyYLrxDxyw1jNw2xsnwWqMDb+Jgj8NB9IAFb4qWpTV4=;
	b=FXJ6lQXELlgLdSVozOIk45dyYbzcYA4jZjykKKQuK55kuCfwysa1i+aGCZTj0eqVrYts
	 I+ihMtK7hh+NOHPb8fhoCNiNa/YkW7y/Nl/O2a8BtvLTJ6FWers2BfYVVYB05sIzlm/dg
	 ANh9UgRcxU2NQqk/IoS3ssbDbbj9FK9OOEpBWnRpa++HrdlZw+ltoqSu23AEQzkXmbGSa
	 rMZs5DwyISELcfNrXWcJxHdjjkp4AT+r21rLNMH/AeQKtF+TK6kxDWlsRuHt7RiWVznp3
	 gj49SSjSyFV9dCulXfz+y/L5bGkKIcN4Ywh+CbsB4ZM03vnEG8UhkPRskiCxvYeX+5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gmch.uk;
	spf=fail smtp.mailfrom=gmch.uk;
	dkim=pass header.d=halldom.com header.i=@halldom.com header.a=rsa-sha256 header.s=default header.b=mKHhYxrc;
	arc=none smtp.remote-ip=23.83.218.248
Received: from tiger.tulip.relay.mailchannels.net (tiger.tulip.relay.mailchannels.net [23.83.218.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B7C606A31A
	for <netfilter@vger.kernel.org>; Tue,  1 Dec 2026 16:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gmch.uk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=gmch.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=halldom.com header.i=@halldom.com header.a=rsa-sha256 header.s=default header.b=mKHhYxrc
X-Sender-Id: hostekus|x-authuser|postmaster@halldom.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id BC4827E35EB
	for <netfilter@vger.kernel.org>; Tue, 01 Dec 2026 16:09:58 +0000 (UTC)
Received: from shared-mta1.hostek.com (100-96-3-135.trex-nlb.outbound.svc.cluster.local [100.96.3.135])
	(Authenticated sender: hostekus)
	by relay.mailchannels.net (Postfix) with ESMTPA id 0A3677E276C
	for <netfilter@vger.kernel.org>; Tue, 01 Dec 2026 16:09:53 +0000 (UTC)
X-Sender-Id: hostekus|x-authuser|postmaster@halldom.com
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostekus|x-authuser|postmaster@halldom.com
X-MailChannels-Auth-Id: hostekus
X-Robust-Drop: 7e0e20a74a04680b_1796141398343_4124806583
X-MC-Loop-Signature: 1796141398343:1649110421
X-MC-Ingress-Time: 1796141398342
Received: from shared-mta1.hostek.com (shared-mta1.mailchan.hostek.com
 [77.75.229.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.3.135 (trex/8.0.2);
	Tue, 01 Dec 2026 16:09:58 +0000
Received: from shared-mta1.hostek.com (localhost.localdomain [127.0.0.1])
	by shared-mta1.hostek.com (Proxmox) with ESMTP id 8C653612EA
	for <netfilter@vger.kernel.org>; Tue,  1 Dec 2026 10:09:52 -0600 (CST)
Received: from phantom.hostingseries.net (phantom.hostingseries.net [5.10.25.186])
	by shared-mta1.hostek.com (Proxmox) with ESMTP id 405216174E
	for <netfilter@vger.kernel.org>; Tue,  1 Dec 2026 10:09:52 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=halldom.com
	; s=default; h=Content-Transfer-Encoding:Content-Type:Subject:To:From:
	MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=WyYLrxDxyw1jNw2xsnwWqMDb+Jgj8NB9IAFb4qWpTV4=; b=mKHhYxrcJyFVo3PjZMkDVS7kXf
	Drzc28DC6HawQtUdw88vZCL0Roh/4qWr9et1Izu6gROTmfu0oNZWAjpvEH7taKrwmmRxf6wykaepn
	WkJxGeRqhWaSATDUIK3FzzBJeUmh5NoZ/QJQpcQp0C9+1IoV5zO3wVAMKtXAh4oB5ZMxcmmZ4QgWH
	9tipYAK0cOKgXfDgB/gl7cejAsDv5tT7IDJIX7bWJxUumIzsy52TPQ4R0JvRbX7cdg3HNaVxXTgA8
	Rm7/JrPVCGzxdfJ1WVaY1C+bBVF9PAnSnR93LG3AXWWdanMqKUA5UT3lBJ9ce5DtTN71EPCLmLikE
	VEcX0+Rw==;
Received: from ceres.hallz.org ([89.145.200.9]:60968)
	by phantom.hostingseries.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.2)
	(envelope-from <netfilter@gmch.uk>)
	id 1xYQQT-0000000EI6j-1cey
	for netfilter@vger.kernel.org;
	Tue, 01 Dec 2026 16:09:51 +0000
Message-ID: <5e65c891-1720-4333-8387-f2903356b27b@gmch.uk>
Date: Tue, 1 Dec 2026 16:09:52 +0000
X-Mailing-List: netfilter@vger.kernel.org
List-Id: <netfilter.vger.kernel.org>
List-Post: <mailto:netfilter@vger.kernel.org>
List-Help: <mailto:netfilter+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB
From: Chris Hall <netfilter@gmch.uk>
To: netfilter@vger.kernel.org
Subject: Catch-all or Default for vmap (et al)
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AuthUser: postmaster@halldom.com


Is there a Catch-all or Default for vmap (et al) ?

By experiment (nft -c ...) I find that:

add rule  ip MAIN FwdFilter iifname vmap {
   $Black_ifn       : jump FromBlackFilter,
   $Red_ifn         : jump FromRedFilter,
   $Purple_ifn      : jump FromPurpleFilter,
   $lo_ifn          : jump FromSelfFilter,
   *                : goto ifnDrop,
}

is an acceptable vmap.

I'm assuming/hoping the effect of the '*' is to match anything not 
otherwise matched...

...however I cannot find anything in the man-page which mentions this 
(arguably) useful facility...

...indeed, what I can find when looking for a catch-all or default for 
vmaps (et al) generally says (firmly) that there is no such facility.

So... I'm hoping for a definitive answer.

Thanks,

Chris

