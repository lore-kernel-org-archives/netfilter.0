Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.222.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220831;
	b=l9FN+jdVULabI8YsXnro5JrmQ6+1yffAMl+WhdaxAoe6rCNQNzU94p5c9d33N5GSJpa7
	 3vHoMuwOAda3nMKCJp9jxhkCg0MPA9v8jz/4T6jd9JQ7YtEm+J3v135SSeyX+p5NlKo/j
	 EkXzJ8UWadNpa41EtB4pZYpM9gHm4ouiDO2nBhqTCUHHEgr79Jf3ymqsM3CwOv3DmeJuW
	 Y5eINeJvxfN2cLRdvGJb9NHOd0g+ku0BLuQRAnSASrFTKzMIHMoRPgiouaoGHLeKfuWYS
	 7ag6g4Yc0PcqYOuBjTI/oMTtxCUqXUYUry4GPc0QE0d18qgp8fibQ/gHlIvvdNDVJiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220831;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MC-Copy:X-MailChannels-SenderId:X-MailChannels-Auth-Id:
	 X-Trade-Bored:X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:
	 Received:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-AuthUser;
	bh=YpyxAODG/zsHpHfYRMHZgpGkRO3BHK9fK/wU6OiZefI=;
	b=YJUDWQ+gdHaGUGrLsMpsqXbZzBzRnqWZBhnSaVv1ot09A8WYIeNcp8LmlHiPcae68+GF
	 ppmqvn2eCBm3BeVoeRGCZMtR477fpL4YcM4CPh66hdfRW31mtI7Wkz+q5QNtCq85sJQBd
	 cJD2044utfknn6FmxqSN3bnPj0A4cWB69ZsmvLjkYE2/7xyenSOhSIuALcbt0GHgknm1G
	 /sCD+I4uXCPZ+2Ld/TEecWhttXRMcngaiTA0XFZlQ071Rzum4dZ2M6pqXdEYcO7+lLDWR
	 RnICZpt8+oBf0y+lUVjMiR/2jH2XOl5XfCGirloqXjVmUZzIxcKPr63AgVJOe11e5TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gmch.uk;
	spf=fail smtp.mailfrom=gmch.uk;
	dkim=pass header.d=halldom.com header.i=@halldom.com header.a=rsa-sha256 header.s=default header.b=a9mjAAFw;
	arc=none smtp.remote-ip=23.83.222.38
Received: from common.ash.relay.mailchannels.net (common.ash.relay.mailchannels.net [23.83.222.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC191606A31A
	for <netfilter@vger.kernel.org>; Wed,  2 Dec 2026 14:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC191606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gmch.uk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=gmch.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=halldom.com header.i=@halldom.com header.a=rsa-sha256 header.s=default header.b=a9mjAAFw
X-Sender-Id: hostekus|x-authuser|postmaster@halldom.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id A25887E2F46;
	Wed, 02 Dec 2026 14:13:44 +0000 (UTC)
Received: from shared-mta1.hostek.com (trex-green-4.trex.outbound.svc.cluster.local [100.96.2.160])
	(Authenticated sender: hostekus)
	by relay.mailchannels.net (Postfix) with ESMTPA id 16B237E0D30
	for <netfilter@vger.kernel.org>; Wed, 02 Dec 2026 14:13:44 +0000 (UTC)
X-Sender-Id: hostekus|x-authuser|postmaster@halldom.com
X-MC-Relay: Neutral
X-MC-Copy: stored-urls
X-MailChannels-SenderId: hostekus|x-authuser|postmaster@halldom.com
X-MailChannels-Auth-Id: hostekus
X-Trade-Bored: 24e0a1026e788d2e_1796220824244_1302546611
X-MC-Loop-Signature: 1796220824244:2881725335
X-MC-Ingress-Time: 1796220824244
Received: from shared-mta1.hostek.com (shared-mta1.mailchan.hostek.com
 [77.75.229.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.2.160 (trex/8.0.2);
	Wed, 02 Dec 2026 14:13:44 +0000
Received: from shared-mta1.hostek.com (localhost.localdomain [127.0.0.1])
	by shared-mta1.hostek.com (Proxmox) with ESMTP id 4FA36615E3
	for <netfilter@vger.kernel.org>; Wed,  2 Dec 2026 08:13:43 -0600 (CST)
Received: from phantom.hostingseries.net (phantom.hostingseries.net [5.10.25.186])
	by shared-mta1.hostek.com (Proxmox) with ESMTP id EED7960A8B
	for <netfilter@vger.kernel.org>; Wed,  2 Dec 2026 08:13:42 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=halldom.com
	; s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=YpyxAODG/zsHpHfYRMHZgpGkRO3BHK9fK/wU6OiZefI=; b=a9mjAAFwvhBde2RmGour7XXTky
	cVDmVg+TsnmSVKe4Q2qXWGKKVVmOCbUUmPIRKQbi9a+NxBR+PYnwZfQSH0/pUroX+7UOVFSnejA6W
	gH1/J8kmU5YkSaL0258lNSBDVaax/ugr9kz5JyJznr4DlsgfKz/aPMBAi4GWKUKpwMT3KBl2AS8/6
	yibSa16CFvXfIgeTdkITt3snpf7jIGOVfEDb49uoEcTiv4XUsVRaGaOLdkrYuijFMBkO1vzbOaZgf
	6/LurBPQfDmep29ZwcxtYsTI0LH451eonib0mWOZktxz3BOP1Bi+FjG4sO10v7f1gNLRlVVLlKKbm
	ua2q6geA==;
Received: from ceres.hallz.org ([89.145.200.9]:60394)
	by phantom.hostingseries.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.2)
	(envelope-from <netfilter@gmch.uk>)
	id 1xYl5a-0000000FKLn-1mw4
	for netfilter@vger.kernel.org;
	Wed, 02 Dec 2026 14:13:42 +0000
Message-ID: <02b17258-5d81-4c67-aacc-fd3ef774f229@gmch.uk>
Date: Wed, 2 Dec 2026 14:13:42 +0000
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
Subject: Re: Catch-all or Default for vmap (et al)
To: netfilter@vger.kernel.org
References: <5e65c891-1720-4333-8387-f2903356b27b@gmch.uk>
 <CAHiFa4c7bP7LHyVq8ZfkRRJeU--sFcgwj9B4Ux5irT3jERFceg@mail.gmail.com>
Content-Language: en-GB
From: Chris Hall <netfilter@gmch.uk>
In-Reply-To: <CAHiFa4c7bP7LHyVq8ZfkRRJeU--sFcgwj9B4Ux5irT3jERFceg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AuthUser: postmaster@halldom.com

On 01/12/2026 19:50, L0crian wrote:
> Yes, * is a catch-all and behaves as you’ve described.

Excellent.  Thank you.

And thanks for the additional information:

>                                       It also works
> with concatenated fields, for example:
> 
> iifname . oifname vmap {
> “eth0” . “eth1” : accept,
> “eth1” . “eth0” : accept,
> * : drop
> }
> 
> As you can see, the catch-all doesn’t need to match the number of
> fields in the concatenation. A single * matches any interface pair
> without an explicit entry.
> 
> Another useful thing you can do is use * : continue to fall back to
> another vmap within the same rule, effectively OR’ing different match
> criteria. For example:
> 
> iifname vmap { “eth0” : accept, * : continue } meta sdifname vmap {
> “eth0” : accept, * : drop }
> 
> If there’s no explicit match in the first vmap, its catch-all returns
> continue and evaluation proceeds to the second vmap in the same rule.
> If either interface name is “eth0”, the packet is accepted. If neither
> matches, the second map’s catch-all drops it.
> 
> I verified both examples with nftables 1.1.7 on Linux 6.18.65. For the
> second example, I tested the input hook with eth0 in a VRF named blue.
> A ping arriving on eth0 had iifname “blue” and meta sdifname “eth0”,
> so the second map accepted it. A ping arriving on eth1 in the same VRF
> was dropped. I placed a counter on the following rule, and it stayed
> at zero in both cases.
> On Tue, Dec 1, 2026 at 11:12 AM Chris Hall <netfilter@gmch.uk> wrote:
>>
>>
>> Is there a Catch-all or Default for vmap (et al) ?
>>
>> By experiment (nft -c ...) I find that:
>>
>> add rule  ip MAIN FwdFilter iifname vmap {
>>     $Black_ifn       : jump FromBlackFilter,
>>     $Red_ifn         : jump FromRedFilter,
>>     $Purple_ifn      : jump FromPurpleFilter,
>>     $lo_ifn          : jump FromSelfFilter,
>>     *                : goto ifnDrop,
>> }
>>
>> is an acceptable vmap.
>>
>> I'm assuming/hoping the effect of the '*' is to match anything not
>> otherwise matched...
>>
>> ...however I cannot find anything in the man-page which mentions this
>> (arguably) useful facility...
>>
>> ...indeed, what I can find when looking for a catch-all or default for
>> vmaps (et al) generally says (firmly) that there is no such facility.
>>
>> So... I'm hoping for a definitive answer.
>>
>> Thanks,
>>
>> Chris
>>
>>


