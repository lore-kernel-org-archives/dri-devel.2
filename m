Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FE5606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=TnarM8Lf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C09E510E0AA;
	Sun, 13 Dec 2026 08:13:40 +0000 (UTC)
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com
 [209.85.219.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23BEA10E0AA
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:13:33 +0000 (UTC)
Received: by mail-qv1-f52.google.com with SMTP id
 6a1803df08f44-9213f004a14so31630246d6.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 00:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797149612; cv=none;
 d=google.com; s=arc-20260327;
 b=stmehLoUOzIYUR9ItSRda/u18h0vzRo1d+RrWW2Pe0S1A+IjTU6OnKZPOrMPU7qxD6
 N1bEbpnPtejCVG/pUM6EI4yH2AJpqGtULEkyZff3jyg7MiaF5MAKbIUNP66RQhzNP1ij
 4biRuPMJ09ZLsFiKW9heBCcC4S4Zl2NTtw7GCvUEpkcAdIa64MmBXML9KrpNXtZwrNVm
 sboD+OeOwhkQK5wZAC6ji00OJJELN8uEz13auI27r4Rjj7Pedv052j7ecY2ZUO3CMfNo
 Zo9o61wyUmiVpx8ZyGuozM0BUSJ81dncuyGx5IGmIhixDn3EszY2AgWjoV8Ku4OjoGbr
 qwzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
 fh=SwZPgj9JQiib/G9VFqfpJjp0e7kY7mVJ7E4xnCB8pN8=;
 b=SKdaHIX24wtloTJWtPn8Ack9tpXcJU6NQBll/JJlw6BM4tmF+TSHhYjxgtJemZ05EV
 05qFbsWSnKSzniFcOgtv0XTt3QxhBz/9yI4zmQdouhwoltPW/IojXmXNWHQc8N/lngU1
 fxH4YTXf6wX/vxqlVwKBkOj1LMy+7EYNLk7yGX0wi/39RwS7+VgCuWAOsh0liMOhs5HU
 4R6njw7ZFXLQXkNJ1ZUtJ0kx0SF7DlPw07HxsXWGyczusblZFqzvuTQhPqnzlUO1ZgaC
 ZBnoSa+VIXXRkMYmhGO8t6Z6ZOvAN5NVT/KnUIP/JGWRp+/1a8KVCMJx5VZlMufyviJR
 Lfhg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso.net; s=google; t=1797149612; x=1797754412;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
 b=TnarM8LfnwaWyM25O/IGb3RjKPC4aJZOMOWQzOZUmRIQUNIFySTyRtajF6W9fTwm4F
 OO2w3JWhw8r67PEdEAYlsmOFgpo55KZKlX9M/SzKlasq9qrsxNvldPZANjBGwwYYJhpq
 XDHpaRjhvMo1cRuk/fKsQaiw+6Eex2SCWecFWGkYq+OqJzHH5c7CXwff/pS+z4/jUz/B
 i9mA3GeiEvzRVz/FKIBMLedfCYdwaSBpWX1aSI0seCulbJeKrZ+z632gHUweTMBULUJl
 FN2qJIA2OXnA4Qpz69YIybawIR4nze6ugY4z3F6YsII+g++6qfm/OrpbWeraK7hTVn3t
 Nr+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797149612; x=1797754412;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
 b=Wvs6ImZG54dzOouJKT9MfsLS/u4at1Y687e0yuX/zQBtk89ckqDbBtCo2J3e5E6EPb
 gydas74NuROf+RWq6owPKhjOpTyOxZjNOV0nBbSDmAhfbHun81IrjfuPYJbAF8r+4gjs
 QwIbShil7og5pOsn22v6ECNVf3TdIvJSNtvE0TXdLBAo6qtJn+WzkSOhQOGVXHQsDcrj
 JvEjTD+IYJ+dWKupBM1VUOfQafXiE71haLUdf+cu2FxeYbldMq+7KAFyeZbOV0cUgPpB
 DBYV+VwSBoiNME7lz5K8q6uE3uT4HzWNrnYbedTgtQj4nRH5CxL3/tPG5aigLcgU0ZUj
 /UoA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5plVLCWvHM/Oi7ICfXKTmPELk2UcjOnNamz7aTGDvbp6SW36/kgXUId5hksga0HIq9Uu9L91yv/k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH4Lyqas86EMTNdfuam+lnVFzofVl0KBnVY8uerMLGMTp6HbsGc
 qLd0mOfuViz4Xg7pHxw9weNoPYa6ThiNzoTLS8tLDU1ea08TLBL8ht1DyRT9CH5uCgIIoAcLDMj
 abXf9i9b2B2PFbyOwVz9jQhvlFEKh35ZUxmzdgIhoZg==
X-Gm-Gg: AZFdTZdR8SMmti02QjWdNyigmz8cXB78YzMpk+5lKLvENkEDe16NIWz8UWQxHveceh5
 ZxpEsYWZr5A2k75u9NDmJxbPKWmod76FVbMt+dg9uCVIr18FCjN+aT1+YgOLijNFKetTdeMDYcu
 jLYfAU2SaxFXzbz6pRuyO00WMRR3/zYqtBWcE01tD4Sz6sf7IS8+r/atXX2Z42J2wDFPVOqAWX+
 RyrUIHb7ccQ2Qu/DaDeZ50VdJpENJMyD0VlmDTgwrAraxgNnzFQYpIF2OP1/OfctGtYPI0c9jo3
 0yzoJlhXrZIzWGUW6AJ2ROGCATn9TEMb/EAz5nb+GEFnLwmLTs4Rb4Y9Jze1Cd/CvEDIrSQDvfC
 IqaOHuTY/4J4m3tByiN5jz00FlJJCENODRa/sMXkSH5vdKufPq3/qQu93ka1HjiFjsbd+f/4MRZ
 hPF0PLS/fytZTFyr3hayM=
X-Received: by 2002:ad4:5d63:0:b0:923:c228:f9b5 with SMTP id
 6a1803df08f44-923fc000da0mr56041106d6.10.1797149612158; Sun, 13 Dec 2026
 00:13:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795478392.git.gahing@gahingwoo.com>
 <c57db6883bb9c977f65d34569f1ed9cb5405bdda.1795478392.git.gahing@gahingwoo.com>
 <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
In-Reply-To: <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 13 Dec 2026 09:13:21 +0100
X-Gm-Features: Aa3M54pjCKILWuW5uYOlampb9iamH3UwZmnBMevQ4pmPm4oj3f5ukwgkPzMwuZI
Message-ID: <CAPsqS2T7WE-DJqot-FoL6z4CfP_w-3jj8kFG=FJh+BJWmuoCxQ@mail.gmail.com>
Subject: Re: [PATCH v18 6/8] accel/rocket: add RK3576 NPU (RKNN) support
To: Daniel Drake <ddrake@baylibre.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, heiko@sntech.de, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
 zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
 alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
 jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:26=E2=80=AFAM Daniel Drake <ddrake@baylibre.com>=
 wrote:
>
> On 24/11/2026 00:01, Jiaxing Hu wrote:
> > Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> > pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> > Chaoyi Chen confirmed:
> >
> >   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock=
-chips.com/
> >
> > Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> > registers.xml, and use it on the RK3576. Count the cores in rocket_drv.=
c
> > against the match table, not only the RK3588 compatible.
>
> In the corresponding mesa change:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43804/diffs
>
> You had to tweak the header generator to allow two register definitions
> to exist at the same offset.
>
> From what I can see, Mesa has another way of allowing hw-specific
> variants of a given register: variants/varset used in freedreno register
> definitions. Have you explored using that?

I have given a look to using variants as you suggested, and it ended
up a bigger change than I was expecting.

I propose to merge this series with this single register addition to
the header, and once Mesa has a more evolved way of dealing with
variants, sync the kernel with the generated header on the next
opportunity.

Regards,

Tomeu
