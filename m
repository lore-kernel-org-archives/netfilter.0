Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154639;
	b=MDNvQo3+CJZkXSd/YMENbabtPux6per9wTRA3zUmIUicNUOSzO3KjNFie7zQPJOhs/Mu
	 Mg4YTYLj4SeLuMX29vRx7yQtHFSxMRlm8YjFgPp+vhFnhJtsNDCkkd6VENQEqxId+NdCn
	 6anqyyAHsJ80MB6YdvHdX4XPzRAbEbLMWXYJiX1iUiDBVUMkZ7RrDfhEpFcO/uwWpJgfs
	 0ESthYwsHXcVhDCGSyM6uxk8BqyhLOeIM/I15s0cGALRlHhvXlpF/Ueh6YJIRKSC6/BqI
	 qOeusoypmfoA7U+VkqHzNBf7TsSDU3uZG762+t2TPXYjxGsiaM2LzxKJ3WRkSX5dhcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=sr9JUiCK6ul3Msa66yLR3WmTj85cb/n8rabBnoI4B7E=;
	b=EC7l1dgmivMVvBe3L5yyWx9emzW8JJOpOHJUTbgHBIFU8P19KI92aJ2PVtZa+Pz88Kc6
	 xgNRQX4u9afqs0PZcorUiN+K83/7zf4VR/OewobS+hRpKYl51bpyinIVsWhY5chM+hMpD
	 I+zWiCNcFde9gAsHVUrNAmiPA/n/Y82aZViPD/NxaEGacyql0ra8wSWk2revkZaYfXIZ0
	 SZjjw17oeMPf3f8q7CahevPriJxjwt1T0E1vUekYLPytJsLkY105+1BP29BnzHNeYtXpn
	 lbC+OHJPO8B2N7auSILcLUukTYUTd+uuvy4kTSOHttaH7cQNJzJ9ldanXMAbAnALPuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmijK3oW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE28606A320
	for <netfilter@vger.kernel.org>; Tue,  1 Dec 2026 19:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE28606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmijK3oW
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dc7eb1442so13168345d50.0
        for <netfilter@vger.kernel.org>; Tue, 01 Dec 2026 11:50:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796154638; cv=none;
        d=google.com; s=arc-20260327;
        b=SgdpWcVXTMqd1I2Z0A8IXcg+llJMYfS29H8XZuDcVXPFMNe8eReBvh3S+oi3oie3Gs
         /tY7O/aUsiLCokxrBbsZ3i38XsBaHr27heT96nf+38RWz8gIg7b7mU3nzE6oR74bRTnS
         m88hIQru/WxEdpCk4vLO1zipM+IgAHOfeZMlJVP1YG3DOaZudwY8UkUN5HfeL1uRnEed
         Uhe1/FmhKW2hcphWryYYPW9/qGSQtn4dPTNsYa+hD/VAQ13/frxSqey1kRW1QEAtyGc8
         r/PU6PIXAP9jb0rdQJrcLjP4f6PQWhFQOrqiFHTmxxY/S5v6sL/eepKqefumQJ+TyUP2
         L+wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sr9JUiCK6ul3Msa66yLR3WmTj85cb/n8rabBnoI4B7E=;
        fh=L+F0zs2EQl8XUDpe0ONcBnT+TkrG+LkTCa/IghCyZDI=;
        b=X8RwWTB+6AzccaF0lWYz1TdFjcBehowL4l7NbD2WONbzaYq7AplIWUgPTrV75EToYo
         byOTJj6y27lZ6pFZbtfKRrtyXtEXumw+CNN4BnKEj6aRRTGDFuAD4fpQUPHKmKxOaX8B
         /IEywUEII7o4YELEIhpDSJgnVsUOhgHaK2o2tYYZYuvE6RdHeCIOMMDTBV2tae+b2xVi
         t9cd+jkWxfitf7/rm5bEmTVQgKS5DMev53ns0imb1m78IR/d9r85HfNP0kSn7YIERRLM
         njEfkf4izG1vXgTFEjR/punSchuHWt9FN865KN9Usknt9AL+j4OmqE6QcQANZxUJ5iX6
         2qyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154638; x=1796759438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sr9JUiCK6ul3Msa66yLR3WmTj85cb/n8rabBnoI4B7E=;
        b=lmijK3oWVrcShzgDtKw/nVLd4+XGUm1+EbQtRGYxmfqXPuJnU5ekcn3hL/Cl9A6HYR
         /9Tc9XcCHUvIuzw8Pvxa0JeN7J3tOvlKMu18TP3O1K0pRCjC7bhqO9keSXLYAq9P00xJ
         NKfPjtXjiHZeGdt7cAvAPNKJCErU16Xzvshx3KMRxEwbINdBD3D4g8WUN7iXxgjXO5Fb
         qhk/waEJeAiYnMLBsDIiBHd7orRncBPj1ncBUUJ0RoF1O/5kkgExyeFW1csNaJRlfzqD
         joLIjGcg+ujwbfaAdaYOh+/VUY4hNP+n3ge77jr/GJWQRC2ENBZ057S5ew66qfwVFJy7
         V53Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154638; x=1796759438;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sr9JUiCK6ul3Msa66yLR3WmTj85cb/n8rabBnoI4B7E=;
        b=hdS043dpxWIHu2GUKIFlcnCJGHIV6KnwEkSKA6hlLv5z3qc4/wH3fDDdkDWSgDivmQ
         DBzEuLNNhRz2DX0nRS/qc/pc0R+Uta3pH2Y2OP+be1QV/9qHiYXA0fr+PEH/92JyEChM
         4Vr6ZVSbxXu+ulzUAsBsGXFsOc6WRj7VjTtTqJEkQkoTxGNp9b8VIEFeqQeCf2q1GNL3
         R3zDeDuqQsTQA/qjjRcfnq/hnu2DZy/i94BXKqgTZvbSLCLR392eYxMa3O+COfbvpSsH
         tLPmEgpPjLvYaR7i9UUSLxfCMHeiqqmwIN0Dsx9aTaAGzcvAC57x4lzJs32yMS8NEkhb
         tOkA==
X-Gm-Message-State: APuU4Z8IDOaHHJ2RitFXV0Q8HFBQ9v88Z8ZtymwzPOLzG3TT+lZtu8kY
	t5y+99pujeeGzEKyY5Wcsq++0ZNzqnPukeFr/d1PdqPPR7klxbmVMo/5fI23xvYDC+KWEX4uHOt
	w1s+mmqgFjBF4mEPnu347seMYnULqt7M=
X-Gm-Gg: AZFdTZfAn/1SCG6XO/3BePAYEYD+ZicoZrIci61XFwKecWowAlqtVbKf8/7gbDOJmuI
	LYQa/zkPLr7qylZPksW/irTvlhIBQobEEMQFmYNRcLjfGPkSt5lJJgZSEw47WWZ4hlqwMHbHDDr
	uHNhlCGbiKNhi1ByD3gjTaJZ5qJWE5Oncqt9X9KITDlpISBt0d1WmyVy3iaz6n2BmiOKXgcnOw7
	HmXbhWun0qRmKPOKqyFkhDzU56x9dQLE5QW5FKqYl87/4Xk7Yo7PiSOVQsbmZQscKO+0xyR8O/W
	6zz0I9z3srpGu3j0yd9z1nkHqyW848V8cYud0GzKUiiGtFqndVqSY51tPnQ0NnVMmE7x1lLetx5
	luvnT4mVGLmTSiSmQ7E01XwN+VAJEH0RtWDb+
X-Received: by 2002:a05:690e:bc7:b0:67d:bb23:6312 with SMTP id
 956f58d0204a3-67df43f6d9fmr18445964d50.33.1796154638498; Tue, 01 Dec 2026
 11:50:38 -0800 (PST)
X-Mailing-List: netfilter@vger.kernel.org
List-Id: <netfilter.vger.kernel.org>
List-Post: <mailto:netfilter@vger.kernel.org>
List-Help: <mailto:netfilter+help@vger.kernel.org>
List-Subscribe: <mailto:netfilter+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netfilter+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netfilter+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5e65c891-1720-4333-8387-f2903356b27b@gmch.uk>
In-Reply-To: <5e65c891-1720-4333-8387-f2903356b27b@gmch.uk>
From: L0crian <ryan.claridge13@gmail.com>
Date: Tue, 1 Dec 2026 14:50:26 -0500
X-Gm-Features: Aa3M54r3SRo-G7bpThXoYDM-zDy8TCuC2Mxjbo4hZqPOV1jUVlSxlfMgTuDnZWU
Message-ID: <CAHiFa4c7bP7LHyVq8ZfkRRJeU--sFcgwj9B4Ux5irT3jERFceg@mail.gmail.com>
Subject: Re: Catch-all or Default for vmap (et al)
To: Chris Hall <netfilter@gmch.uk>
Cc: netfilter@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, * is a catch-all and behaves as you=E2=80=99ve described. It also work=
s
with concatenated fields, for example:

iifname . oifname vmap {
=E2=80=9Ceth0=E2=80=9D . =E2=80=9Ceth1=E2=80=9D : accept,
=E2=80=9Ceth1=E2=80=9D . =E2=80=9Ceth0=E2=80=9D : accept,
* : drop
}

As you can see, the catch-all doesn=E2=80=99t need to match the number of
fields in the concatenation. A single * matches any interface pair
without an explicit entry.

Another useful thing you can do is use * : continue to fall back to
another vmap within the same rule, effectively OR=E2=80=99ing different mat=
ch
criteria. For example:

iifname vmap { =E2=80=9Ceth0=E2=80=9D : accept, * : continue } meta sdifnam=
e vmap {
=E2=80=9Ceth0=E2=80=9D : accept, * : drop }

If there=E2=80=99s no explicit match in the first vmap, its catch-all retur=
ns
continue and evaluation proceeds to the second vmap in the same rule.
If either interface name is =E2=80=9Ceth0=E2=80=9D, the packet is accepted.=
 If neither
matches, the second map=E2=80=99s catch-all drops it.

I verified both examples with nftables 1.1.7 on Linux 6.18.65. For the
second example, I tested the input hook with eth0 in a VRF named blue.
A ping arriving on eth0 had iifname =E2=80=9Cblue=E2=80=9D and meta sdifnam=
e =E2=80=9Ceth0=E2=80=9D,
so the second map accepted it. A ping arriving on eth1 in the same VRF
was dropped. I placed a counter on the following rule, and it stayed
at zero in both cases.



On Tue, Dec 1, 2026 at 11:12=E2=80=AFAM Chris Hall <netfilter@gmch.uk> wrot=
e:
>
>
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
>
> ...however I cannot find anything in the man-page which mentions this
> (arguably) useful facility...
>
> ...indeed, what I can find when looking for a catch-all or default for
> vmaps (et al) generally says (firmly) that there is no such facility.
>
> So... I'm hoping for a definitive answer.
>
> Thanks,
>
> Chris
>
>
