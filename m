Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C67606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhZo0Aae
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65BCC11308D;
	Fri,  4 Dec 2026 16:38:07 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2CFD11308D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:38:01 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso1585795f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 08:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796402280; x=1797007080; darn=lists.freedesktop.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
 b=NhZo0AaeieM8j+VDVTNQdtHNyWdNtq3lGVNShvrwlzNVXhtLfj4+k2lg/2pcXV64++
 oYpulYTAVyA+HWLcWeylCvq2XM8Eapm7syUlD6x1HFVlEXlqHgyF6cDr65/t2WDQtzlH
 IGQAwPSPrbAsFOuZT4Ljg9aEeW7VDHnPoW6kvwdpa/opKnOLUgEXMsA+O7/rwQ4KVfPv
 R8X7bCbstFk5JYQkXZ1CKFiIvyUrtoyfy/nbvH9/GdV/Uzypi1z/RYSc/NbRr2HBs7Vm
 pV99HCugLtloZzBSOdyo3PHFZXlHXvSlqLzPpFqW2CVJrbVtKsy3xb2ZVexKCxAysf/O
 Nucg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796402280; x=1797007080;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vnMMaN/XBjUVXkY2qd8rfSin1ojW5nHtXTx91WsS3pY=;
 b=bXi9xh+pc66ahtJm5QPZPplF6iIX2sGph0KCLCoxsIgLfE8198G5pEihe0BXKS+ruq
 k49Y0tazakfMAsBWJcklHxkJ+KbX6OnRiSEqZAU/B/1t+oiy+v19I0/8U5iqO6hoTXQX
 XOyFzkA1ECtCQonW40SolNwGvNbdTnvcMyRH+atG8xBEZaftojEVAOiSZj10jEG4hC1h
 ALH+01vwN06viva1D8EAtdkJJO4BlTaZ2yka0ZQFLboTUaG9A1zwydRo+xJxOhR5FPA5
 g8uAMOnE33SmgzxcmXdt62l6kU5XF1gJCEHJ1rFaof8XMbB65e7NQDodSPrySasRA9/6
 cFMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGWDd+TlYpaCq8RPZSOolLJ6SOrCDjbsOsh6c1hmJYmkitXunDQ+vRmylqFBEoNN3+wBj57tkABRdI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ovo3uJVwwWOv1JibGC3iZi1VU04FgFyUXIA5urI98VLJ2WOIe
 uTQvKq/BFFLI0e7jB9hE5g/nf0wvXEAIDe3yfnZABj+KHF1WvhJKxjoS
X-Gm-Gg: AZFdTZcH3fgMzBrgHha2a95yjc4ODwl3nvPFPHE+d8ycIMg5iE3b7aK+uqcOqz8HGjK
 2SAfcqcWM9PTSQd/Ssq54spVglcrbQydOtvFt+lfEeiNAy0kKVWE+Z8iqbvhovxaDc0pG2h7tzb
 GgMpVMWQ364PRi5sXPlf+17vn5AYlDZP4OkRvamlgAJBKNGpFPT7ETQVWBLgFY0QGGRPLX4F4CW
 eRSpU9DZYSHHJ0Q47RgpjSRu5Q0ZgXeadmHwNmvFRcBWbsgStgDpkBJcDPgInIGWtVPRTJ0spa5
 HJXhi4HoTzcYBDia8HnOhb/YHfdHvkh/ugwm3r8pr4Nc587+KUiLfYvPRBoOoYuG4kJCeHMqVOT
 2BPzttJ+0wNkduFcOxAHGkDiF2ICyscXv+pk8764XiYykz2XuHLUi731jOjpeYFjpaN7VQhVBVJ
 ekPom0fLqzb0wHMNWLg3EGCy1at8ZwVFM6HWIFk0/ksHDv2IBgKlp11OZyPbJJeug2pxPIqvuEh
 YAZgxNRjlIlPr2KIAs5PVy1S8BfurxTnATuVHvIK4bHL7au5FgYQD9pMHrSEp1X03Yv6zTquzSp
 EodfDGex/6Px7MKql+Iqe7RturprWxwWn9SB9PHSaNPTJn2DrekOc25Hmg9LamA=
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bbeb60246fmr56196345e9.0.1796402279980; 
 Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Received: from eldamar.lan (c-82-192-247-196.customer.ggaweb.ch.
 [82.192.247.196]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbdff53b41sm190394225e9.0.2026.12.04.08.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:37:59 -0800 (PST)
Received: by eldamar.lan (Postfix, from userid 1000)
 id 6D4C5DC05EC; Fri, 04 Dec 2026 17:37:58 +0100 (CET)
Date: Fri, 4 Dec 2026 17:37:58 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: stable <stable@vger.kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, Francis Laniel <laniel_francis@npnm.eu>
Cc: Karol Herbst <kherbst@redhat.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@redhat.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, 1155040@bugs.debian.org
Subject: Please apply bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix double
 vbios init checks") down to 6.12.y
Message-ID: <axLsZp9QlnabnNm2@eldamar.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg, Sasha,

Francis posted this already some days ago in
https://lore.kernel.org/stable/20261125111925.8651-2-laniel_francis@npnm.eu/
. In Debian we got for 6.12.y a couple of regression reports, said to
be fixed with the bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks")  commit.

The problem is that 2139cb633d48 ("drm/nouveau/devinit/gf100-: try to
avoid double-running vbios scripts") got backported to v6.12.118,
v6.18.64, v7.3.5, but bf57105b00e3 ("drm/nouveau/devinit/gf100-: fix
double vbios init checks") is missing.

Can you please queue it as well down to the 6.12.y series please?

Regards,
Salvatore
