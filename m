Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71AB606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZNZ9EJl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EABE112606;
	Wed,  9 Dec 2026 19:33:14 +0000 (UTC)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com
 [209.85.208.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 909D9112605
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:33:08 +0000 (UTC)
Received: by mail-ed1-f46.google.com with SMTP id
 4fb4d7f45d1cf-6b7ddb99db4so1826491a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:33:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796844787; cv=none;
 d=google.com; s=arc-20260327;
 b=VS9KPVk/IMJChKV5YNIOvCDB3SnwdYqulvhWsVHbbNi3aZZwFVt9xj5QnyNEsO9Jkz
 7QProIgDwfuNLYvAfwd9TDrSv44Mi+I5b1XM4iNtUlu1MneGNQesTO4ZppxNFeRDgSvG
 JmgL225O+jfwBZf/nnmfPh1cSRnQKBallVO5C57L0gSUXmDgF7+SrJU+1mWYi5Mg13YN
 jjVrGHimiC4ZGC7XaF3m9N8vp9mvL+rIjfF8Ywc5nEZ286kbtn5cTf/KWTlH41H8u1IR
 N2XzARUSYb0JYvjpPyfgB2HVt66DnPdKhw3/Ap/nip/1YQbjaMUFc9yYONgd1CivZOyH
 G+Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=4DxAaeSXmePE4icCIEXU3ktBKVwM1Azb0LA8JHbafN4=;
 fh=bj0OGuVoMa1Ov3vTycEX9kog2qaT5RVAIwUYC1S58MY=;
 b=Z1WEebjcQ3lrDixU1YVqBXv+ODydF9Y+y63H7T8t3+rxw/Hrq59//NikiLRTTl7KC5
 ya6iGmwvCDJj8Jl04op3rXBautJ+huxTzAwynH95Rv8Fje1hd9XrEiIQHhtXZIzKpnNp
 TFS+umFBeA4bwkEo9k+hROVGMndL+MZTub6ICtah6g6HlGmNLut/7ypsEQ6pCgD1nQ9n
 oW+TcwmvpRG30Q4ec2f7b5GdqFtKULflp9pIXUmVsfEu96ZDcSzKbiYgnXXQqQ9arMqo
 BXUkVTvk8FN2AzSICaHetsmH3kNQlUIdH71z2C8DfRWM9EguuQ3pVdiZvaHWCse5ga+V
 Th4A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796844787; x=1797449587; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4DxAaeSXmePE4icCIEXU3ktBKVwM1Azb0LA8JHbafN4=;
 b=oZNZ9EJlSbSlrC4C/g2siM8nfQ16j8XYYknjvyRq9t8aYF9JjI4Pekyxoq/CYLj5tE
 lP9ybWta5hk0T2Dz2R6jpwjVrdBy7ZiMMZQItjQDEqtH9IhqdKEIscc2XkVsaI49M1Hu
 1+8xqypOPop6EyIx5TsbHOt5zjOYh2kly97a83kjgfwKuZ0BL/6JbDZY6qTgGx2QGRMG
 6uWsPk3hTbuJDJdK6pdl2X00XrQmwgT1RmebAf5vyTTwcekE06P1tAc6xNuBRt3Z7RuN
 /vrBCYXIF3ks4sxEZNfW2bcMlD58o2JRLzbt/pGS9NlPED7z5QFg9MRt9LQwO7jXsnM8
 pAJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844787; x=1797449587;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4DxAaeSXmePE4icCIEXU3ktBKVwM1Azb0LA8JHbafN4=;
 b=VTgk+6iOX5RpWaPKoIr8+57JMFwRi3cD5BYnXoJ2fW/bckWEVfRi8O1KHWVL3dXBj3
 Fg6QjYIMnqykdnHNBKkCDyJ50uMN9Z96hnbgfkQFEmHrKf6Z9SuDW0Szxus+ryfufHcm
 9N4gZulP101WZfJC9ysaDsNJCnCJxAaprIDUpCLmQb/tWcsn0ZriX+86Dp3kRnJWZCf3
 BHN3YYS6AFZp5YiK7uSNe1aIa+go9FPxVB/vzWYNCRborYAMi5F7YhOlwWy4CWLcye7Z
 3jA1B5i/ad3CzUOzTq3eSojhJyj7YeKyosRtak3OV6IRIlCORObiavECtMAq54vOqx+Q
 2zcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHwJgbtb2K2DU3wYGhF/mfb/dje+OH46qQ/wXFAlh2K/xNcoRapTYsMJtwOCWY/osZ7m/jPi1fQqB4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFH5VPJZ/shq+cxzM2cofjTK26sbUTDNx8cKuGgewLUwlgG62Mu
 5KEMD4JvmNbJzA2Djk4sKFCx64DbPda19fQk1lqUg2SdMM9fbT1B4hGrjw7d88AMbxI5bSfgljz
 8kAUx/2ysndS4PRDb96R7U4W9SfqQX1k=
X-Gm-Gg: AZFdTZfs5GBQ4XuJLvPwhilNb+igyDWCDtR6R37uQr7nwNZ94Ot2YK82DJCjEGPmWl6
 TSzGdtCElJ7ZgbopPXjjnnxZHAjRur9j6Fsibp+NBMwraO+BJtcGeXpx6m8oHWkuoR+jFC/pBRJ
 eSajK3tI0WoyWYsNzo1LdCOUljfo7rEWlDEKqoMJpzkc7zYjSRwlDE478mdJg7BM9TFSEyWsa8m
 KN0iJLWE/+Fg6zZCeujdvBQBeKABfd6XUjZFGjh9xRcPUeCo3vFG7ITlhAtw9Gj5w2uP2JzSp3X
 Wd/ppxNz6g2nvMRidPBhcHvS2RWEtgx7F0JUs/myvqjilnYNN4gNXaQcw5fpmPb4uzZB6LEyHf2
 XgmWZrp5hZa+4ZZlvsco7ApPYZSPtE5sypcBrmOTC9e84mWwrzNu2nz5pfukmokn9vpk=
X-Received: by 2002:a05:6402:13cd:b0:6bc:3179:8ed4 with SMTP id
 4fb4d7f45d1cf-6be65df9eaemr2368951a12.17.1796844786776; Wed, 09 Dec 2026
 11:33:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAMeQTsZbLYpPKySm9ubYc8pw0t62ZEdKkkzc4h3Hdjq-9pGO6A@mail.gmail.com>
 <20261113085341.61992-1-jttelaak@hotmail.com>
 <CAFGNeajPo8DrqNbM+86AQz0LT98a69_+T7R8DoKAX4Q2LJE0kw@mail.gmail.com>
 <CAFGNeage70+BaM6SP-q7YAgp-tgrATuO7m-eEoN6ERr0mC55aA@mail.gmail.com>
 <17f2783e-9157-458b-8463-f98395e391ca@suse.de>
 <CAFGNeagxEcfPuEHFt3TxKhCDoZ0HODpXwXcKpuBxKK=09FkRMw@mail.gmail.com>
 <CAFGNeaiYntE7dQ=-sgaM8gRKuZ+wQ-479ShXKW8v99YVSdHn5w@mail.gmail.com>
 <CAMeQTsazkHgYiCnSEC67useW++0WEY8E0RS1ShssWybrWCGuiw@mail.gmail.com>
 <CAFGNeajczb-2Xcjfaj82hc-hprJXRHsr8uSudO32j6S17T+YQw@mail.gmail.com>
 <CAMeQTsb-Tjzu6i8Fa4X6Ta-JdRPd6vf--eEePTzZKvPuPX5GGg@mail.gmail.com>
 <CAPY4CJ5=+fXRX=29uS_oxwVQxstAf4WoFNVSYaUiYmWEjar5Kw@mail.gmail.com>
 <CAMeQTsab5H7F5CFvd_XkDndmMiBXRSYBhrMHAf9jynzEqaWp+w@mail.gmail.com>
 <CAPY4CJ4Pq0gXUdGiEp-6srpVUBxYUXPQgOAJr1PJK3SeVn_Rew@mail.gmail.com>
 <CAFGNeahyKxLV1fMp_diNAvXN2JrdRVPt7NRJ5SDuLrfGQ1V3Nw@mail.gmail.com>
 <CAFGNeahDm=GM8J=C0hmVBN5HS0thoMJZNVW4srW6WoAFHaxNdQ@mail.gmail.com>
 <CAFGNeajVapHL-mQUr1=BR-O5cMng_f-YJ6=7g4+_sedUbpXiJg@mail.gmail.com>
 <CAFGNeagt99cZXXg6i8pi293wN4aD5e33hqrKeLmWmU48BtYqHg@mail.gmail.com>
In-Reply-To: <CAFGNeagt99cZXXg6i8pi293wN4aD5e33hqrKeLmWmU48BtYqHg@mail.gmail.com>
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
Date: Wed, 9 Dec 2026 16:32:54 -0300
X-Gm-Features: Aa3M54oUT7edyHaynOIkLvcV5bmc23K510wGNE52v99hCNRNEzeQHIMmrnaZO3g
Message-ID: <CAFGNeajT2Z8=k6nL3-j8DodPB_b58X3DT8t0O17Rgp81QR-Nwg@mail.gmail.com>
Subject: Re: [RFC] drm/gma500: SGX535 render ownership,
 MMU and failure handling
To: Joseph Telaak <joseph@telaak.dev>
Cc: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000003b7e1106623887dc"
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000003b7e1106623887dc
Content-Type: text/plain; charset="UTF-8"

Hello! I hope everyone is well. I'm working on the atomic KMS
implementation, Can I send partial incremental implementation patches for
this?

I physically tested my series on a Dell Inspiron Mini 12 and on a fully
emulated GMA500 in QEMU


Em ter., 24 de nov. de 2026 19:57, Gabriel Gama <
operatingsystemsdepression@gmail.com> escreveu:

> Hello!
>
> Some good news from my side: I finally managed to get Wayland and XWayland
> running on the GMA500, including dual-monitor support!
>
> It was quite difficult, but reusing the existing DRM/KMS infrastructure
> helped a lot. Both hardware-accelerated 2D and 3D are working in tests, and
> I'm still working on their full integration with Wayland
>
> Something that surprised me is that Wayland with CPU rendering feels much
> faster than Xorg with CPU rendering on my Mini 12.
>
> It was difficult (very difficult), but definitely worth it! Surprisingly,
> getting Wayland working was easier than getting Xorg working.
>
> I'll also start working on atomic modesetting in my experimental driver
> soon. Hopefully, this work can benefit other hardware supported by gma500
> if it eventually makes it upstream
>
> Thanks, Gabriel
>

--0000000000003b7e1106623887dc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello! I hope everyone is well. I&#39;m working on the at=
omic KMS implementation, Can I send partial incremental implementation patc=
hes for this?=C2=A0<div dir=3D"auto"><br></div><div dir=3D"auto">I physical=
ly tested my series on a Dell Inspiron Mini 12 and on a fully emulated GMA5=
00 in QEMU</div><div dir=3D"auto"><br></div></div><br><div class=3D"gmail_q=
uote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Em ter., =
24 de nov. de 2026 19:57, Gabriel Gama &lt;<a href=3D"mailto:operatingsyste=
msdepression@gmail.com">operatingsystemsdepression@gmail.com</a>&gt; escrev=
eu:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto"><p>Hello!</p>
<p>Some good news from my side: I finally managed to get Wayland and XWayla=
nd running on the GMA500, including dual-monitor support!</p>
<p>It was quite difficult, but reusing the existing DRM/KMS infrastructure =
helped a lot. Both hardware-accelerated 2D and 3D are working in tests, and=
 I&#39;m still working on their full integration with Wayland</p>
<p>Something that surprised me is that Wayland with CPU rendering feels muc=
h faster than Xorg with CPU rendering on my Mini 12.</p>
<p>It was difficult (very difficult), but definitely worth it! Surprisingly=
, getting Wayland working was easier than getting Xorg working.</p>
<p>I&#39;ll also start working on atomic modesetting in my experimental dri=
ver soon. Hopefully, this work can benefit other hardware supported by gma5=
00 if it eventually makes it upstream</p>
<p>Thanks,
Gabriel</p></div>
</blockquote></div>

--0000000000003b7e1106623887dc--
