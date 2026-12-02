Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.223.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220208;
	b=SKvmNco0bQb05t/sX8/SPjLihML0nyWxH1FLSxLBYxkQTCYmtrXr/11W3/QToxqTZiwJ
	 rCrMRN3aqXzAotEQnSFKxdSM+HNHGptMIY11iZ3irgwAKRm5+WcTZFC6127LqGc09WDXi
	 VmmM7xWzuGxEjN2ZkNAlTmfn1X3qVDVCQuL0gPbcLci10z8PnTAD2CMQ4mvGn7CZ1Fb7m
	 RXOdI/u1oQCvQJfwI7SJHs38AStzSju097OEwX8ViBQ4EAHRFNo/2tKo6sXlu5v07Fog7
	 mMMMplOFhwy3+vtPsjGX2s4+oI2MErLy1ubV5voRokdy+u0oQKlLili0Y43zR5IRwhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220208;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Bottle-Tart:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AuthUser;
	bh=4ngND5YLpLBavVmbpKNJmzLtiRGpNV4az11oCLDVjGA=;
	b=neX8tj14j147OH/d2rw33Zq70Hc1sT5EcFRk1ZtVcvRTLgnmF9qUHHOMRTGNj5aYw8GM
	 zLX/gd1O46gD5RIqCg2M7NCRHdcbfW8f1r2OOh3JN9AD3dboVW+tNkPcVv1Q75JgF/4AN
	 zSfAYU7WoSP1uPM6PqXHv/viJRfpy0ORGB132C1mfdAymNBDPKlPDEn6sKSL5LyJbFv22
	 C2tlUOYgCmJcoTSsoqL9xO1cAe6wHgF32CSmg82CWQA/fBUR71Dfo2Oz2WawFIVzGPMBk
	 ZX79FuvB4R6BwjoztlzSEGNawG5ighNUs3iOvYll+rQqEWyktUnfX02KWxHSgSO1iMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gmch.uk;
	spf=fail smtp.mailfrom=gmch.uk;
	dkim=pass header.d=halldom.com header.i=@halldom.com header.a=rsa-sha256 header.s=default header.b=gX37lymi;
	arc=none smtp.remote-ip=23.83.223.166
Received: from silver.cherry.relay.mailchannels.net (silver.cherry.relay.mailchannels.net [23.83.223.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B923E606A31A
	for <netfilter@vger.kernel.org>; Wed,  2 Dec 2026 14:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B923E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gmch.uk
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=gmch.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=halldom.com header.i=@halldom.com header.a=rsa-sha256 header.s=default header.b=gX37lymi
X-Sender-Id: hostekus|x-authuser|postmaster@halldom.com
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 58782802330
	for <netfilter@vger.kernel.org>; Wed, 02 Dec 2026 14:03:21 +0000 (UTC)
Received: from shared-mta1.hostek.com (trex-green-1.trex.outbound.svc.cluster.local [100.96.7.119])
	(Authenticated sender: hostekus)
	by relay.mailchannels.net (Postfix) with ESMTPA id B0F5A802387
	for <netfilter@vger.kernel.org>; Wed, 02 Dec 2026 14:03:16 +0000 (UTC)
X-Sender-Id: hostekus|x-authuser|postmaster@halldom.com
X-MC-Relay: Neutral
X-MailChannels-SenderId: hostekus|x-authuser|postmaster@halldom.com
X-MailChannels-Auth-Id: hostekus
X-Bottle-Tart: 2af619d9249aa44c_1796220201031_3901901780
X-MC-Loop-Signature: 1796220201031:1720007387
X-MC-Ingress-Time: 1796220201031
Received: from shared-mta1.hostek.com (shared-mta1.mailchan.hostek.com
 [77.75.229.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.96.7.119 (trex/8.0.2);
	Wed, 02 Dec 2026 14:03:21 +0000
Received: from shared-mta1.hostek.com (localhost.localdomain [127.0.0.1])
	by shared-mta1.hostek.com (Proxmox) with ESMTP id E7FC2612ED
	for <netfilter@vger.kernel.org>; Wed,  2 Dec 2026 08:03:15 -0600 (CST)
Received: from phantom.hostingseries.net (phantom.hostingseries.net [5.10.25.186])
	by shared-mta1.hostek.com (Proxmox) with ESMTP id A8C5B6000E
	for <netfilter@vger.kernel.org>; Wed,  2 Dec 2026 08:03:15 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=halldom.com
	; s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=4ngND5YLpLBavVmbpKNJmzLtiRGpNV4az11oCLDVjGA=; b=gX37lymiN5VB9Kj0DwdBluByAG
	VwDMkJ5FDEDzc05bpSEb/7dr+hby/XGE3ymp7Gyi5u81FY4EiOGHyqp8qBW0PoslVrcs/Y5QFxznl
	TLDS/lSqPxp2imfyTt2dadZxL2gcvcLuuSnhn+9xlWPVUiBdTuC6varwV2NRqGbXSOQY/v5UAwGSA
	ahEpA4dVQB8PVInY++XEHinMIuWxxRXyh5hYyYZZAkFjCKj5Ycohv4B8lrLZOPqaxyI6qHJ8cwXeO
	cFNa/MVmV6Mwak0zJUrHrabBYAlvVENxP7fLarU3GlVfre5sT4IyK8nh08qPjZI3LkMYunXCj/25H
	6zKZDcDg==;
Received: from ceres.hallz.org ([89.145.200.9]:59923)
	by phantom.hostingseries.net with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.2)
	(envelope-from <netfilter@gmch.uk>)
	id 1xYkvT-0000000F4F1-0Wx2
	for netfilter@vger.kernel.org;
	Wed, 02 Dec 2026 14:03:15 +0000
Message-ID: <f6a82026-18e0-42ca-9dd0-7a1bf50d4404@gmch.uk>
Date: Wed, 2 Dec 2026 14:03:14 +0000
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
 <2a002589-a714-43ba-9c98-79e4eec2374a@app.fastmail.com>
Content-Language: en-GB
From: Chris Hall <netfilter@gmch.uk>
In-Reply-To: <2a002589-a714-43ba-9c98-79e4eec2374a@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AuthUser: postmaster@halldom.com

On 01/12/2026 19:53, Kerin Millar wrote:
> On Tue, 1 Dec 2026, at 4:09 PM, Chris Hall wrote:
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

> Correct, as of nftables 0.9.9 and Linux 5.13.

Excellent.  Thank you.

For completeness (for the archive):

    Linux 5.13 reached end of life on 18 Sep 2021

    nftables 0.9.9 was released 25 May 2021

so probably not an issue as of 2 Dec 2026.

>> ...however I cannot find anything in the man-page which mentions this
>> (arguably) useful facility...

> Indeed, it remains undocumented.

Hmmm :-(

Thanks,

Chris


