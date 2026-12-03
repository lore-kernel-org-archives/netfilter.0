Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335958;
	b=t3ie0oAdeknAv7H5bvnOuo8P8BdZMQdfA7pX7uRSyDBwsDMux3gZmARSsgRfymv8X65n
	 jHab9Fu5PjqcowifdoBVAQveRXELqniXQuMzSd69+/+oJ9k3examCAVN7ipLbyocyzYTi
	 gvWrfIbGpw0BqSZa+i6LjAs5F67l4kcpo+KL1jUZj+lmCBa0Q4sTK0dhRU6mrgboOgXC2
	 EDknYlO7FRFakNZbwWBrBInTKOQnafx/mmWcKot8lnNHSRWAkIBmit08Euic2wRU95CDw
	 L3Ae3fa7lqGQY+zrUDhNzaKQhhp7GrOZshW5Nf2rDg7mI21dXxpCyXlORY3JUNSoiaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Infomaniak-Routing;
	bh=59fLBVrOZ4A8ZsDFkvYiOslfROc9xzZB2P/kthLA5V4=;
	b=yZ0lAmY3OVrQZNiEHG+5Hw5H5K3KCuKtqRSOLRulkD7F3Pt3gjwZce+Z3A1by54a31q9
	 VX5VMKaupO2LA+tTBs2vc7m3s9h1xoRWxklFAasGiRCHeiqckCdk4F5OEQMOeGZaRqcuw
	 jk6R8ib8XgrOXBnZpVMJCbxgn+IBMFEnA09gOn7e1gGzNY4dmzjPgTypJ/7hKyxabyfRb
	 WpF06F+LnraMz0tXdJUVkl8W32WBC/l0i8sJBayf4++WLhcGH67XrBXKnG/wfceO/Kmpw
	 uLsn9LpSvuzrvfX3c4Ubnq2oGhjYQWyrE4FCwHiCcbc4BQVMjfQsZdk7nhD5hZ79KjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=circuwave.com;
	spf=pass smtp.mailfrom=circuwave.com;
	dkim=pass header.d=circuwave.com header.i=@circuwave.com header.a=rsa-sha256 header.s=20261114 header.b=AuM2LH5c;
	arc=none smtp.remote-ip=185.125.25.10
Received: from smtp-190a.mail.infomaniak.ch (smtp-190a.mail.infomaniak.ch [185.125.25.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8217606A322
	for <netfilter@vger.kernel.org>; Thu,  3 Dec 2026 22:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8217606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=circuwave.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=circuwave.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=circuwave.com header.i=@circuwave.com header.a=rsa-sha256 header.s=20261114 header.b=AuM2LH5c
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgTQ45KBtz1DS
	for <netfilter@vger.kernel.org>; Thu,  3 Dec 2026 23:12:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=circuwave.com;
	s=20261114; t=1796335948;
	bh=59fLBVrOZ4A8ZsDFkvYiOslfROc9xzZB2P/kthLA5V4=;
	h=Date:To:From:Subject:From;
	b=AuM2LH5clKtzYu1hPQUGFhcf1khfzUmvVLcdg0aXQbpdTzlXBUi2FuL+QKi8oXIDX
	 8mq+619GcruhpoMVOyGwolizgq5G5Sx+mj/iac9+PK87QK37rIeH/cosGheKEcT6Eb
	 LwKv4v1JX1meQh7dS2Srb7s2KfN/E9Q6+3UE2eW4+tlEgZVRB3Ehm6itH3L7b1ZF8n
	 8OLgBxRTueEVZqMkYp+e4j5WX6QtV5HhK7jK//nyXw2IPLsRKkAyMOAxcKVqh1fa1X
	 4RFS6CPykTrfwYZwFSief7VBNwSREdRdLA7S8UbatBKCn0Fh62K3vb7jMZhz19zzBo
	 lOIp64AyteaSA==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jgTQ40RlczwZQ
	for <netfilter@vger.kernel.org>; Thu,  3 Dec 2026 23:12:28 +0100 (CET)
Message-ID: <c6da5ca1-c8f2-42f0-af4f-438723d8dec6@circuwave.com>
Date: Thu, 3 Dec 2026 23:12:27 +0100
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
Content-Language: en-US
To: netfilter@vger.kernel.org
From: Adrien <adrien.chiff@circuwave.com>
Subject: Suggestions for improving the nftables wiki
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

Hello,

I am reaching out to you again following my last message, which went 
unanswered.

I stand by my suggestion to improve the explanation of how the 
evaluation order of rules within the same chain works, as I feel this 
topic is not explained clearly enough — or has even been overlooked.

Thank you for taking the time to consider this request.

Best regards.
