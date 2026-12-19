Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695B1606A32E
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 00:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=oUxZfBDF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBF6410EB93;
	Sat, 19 Dec 2026 00:24:37 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6867310EB93
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:24:31 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797639870; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:bSsazyLPoRjfKUdbVHp5pOCbKXiK
 udoilyX3IfnNOsI4VqtGd+cYG5EpYDf70EUf83sxJJBah+xd+WOprfXE0/q1Gv/hkDagpDqSMe5
 UeSMllnVzJdqS8tEcyCVY9WaB2YqyBMRBPBOa7h3m5vGF0Gk+s2sBtLV+HKq36ukevZODMl/+fn
 4UojUN8SlCa6lXj9hhFG3fDjV9XAFe6DKIcKRCKMAQI0/oWKLvSHwne3tPeXYII6t4CJktWPUje
 gWN8oawgEi/gRsbiMBg9HLAcSjOkp1URvmQE5UbbEgQDkBS9PLHW5SUGPa2iQOJFlkmDvVRnXuF
 8BZxTPcBhhI4gA==;
Message-Instance: m=1; h=sha256: 9M9dhCr7F9FkCwZADeOtSUamr6PamXqbEMJI/qOMvfg=:
 402avxaZB8Wp1x83cbS5Iz4ynXUmbiDRObTHmV2QaDc=, sha512:
 6qfcQKR8tHL3oo3qw9zW5M26OjBDS93F5dShnl0YMPNeeYjR07r6gZcunb8IKwr9vQk+A/mVTySlqgBbbT73Tg==:
 p3+LKSxr5GD1HYACv4Ib0NQ1+IXrqqEy0wkZ18Srp57E+uuaQJtbGsjdW6G8JGMseH6znRpp9FZJe6L6MpK+Pg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797639870; x=1798244670; i=deller@gmx.de;
 bh=kU+6hxQSZezlQbN82YMyMGbhtVG9uuXRd3S/ibWo5NE=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=oUxZfBDFOx2TNkExArnfE4/mjLlX4kOlMeP0txgP0ogZacNqD7OSbU5ONx7H3xDp
 q8AJUWjUK81mLlnnr1FU4hPOE0GvqlxAaOFEzxkZzOx9ZYnHzRR97JL2PYV10U7ia
 LEQYfMeKR9FOiLfH2bWpIuy2+JdVEdRPDuPR/klSNoL+M5J7jHLW2kqMzAPixKnWw
 hBq8FCuKXk6dnTUUs8jbyLCz+ZbxUIlLzYtv/opZLnH2WqaDisPWioDKIb9+L7O7C
 dD99TGAY5kQn6FYpevaJoqjrV7Co3UgFo8Tu6U5S28DHcOJFhq1auhx4ttWDpF0en
 06Njn1lPXTjzKcgNYA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MvK4f-1yV1qu2t3x-011VXy; Sat, 19
 Dec 2026 01:24:29 +0100
Message-ID: <2866dd3c-acb6-4990-bfbe-693bef88e6e5@gmx.de>
Date: Sat, 19 Dec 2026 01:24:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] fbdev: tdfxfb: Keep the strap bits when booting a card
To: Clemens Zangl <clemens.zangl@gmail.com>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
 <20261219000924.53230-2-clemens.zangl@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261219000924.53230-2-clemens.zangl@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:59nRbOdJydsWuPbErczHOp7ZAcpXmKinc+fpquf1yXtWZAoc88x
 9LBEt56f4jpj9p8ed0ikjPC8vOlj9VGpXFKgsax6b2WtfIVFGaawS4ZZXpvb72Za87rCeBA
 0clkvCi3gAkxVY6TfgD1bzWuk+GgQ5V9P+DYcEPHbx1b6xZO9fpajrqVki3AOBDtbafyuvq
 KviHHHpuivY2UGKvPMvsQ==
UI-OutboundReport: notjunk:1;M01:P0:Vz6+4i1KzGU=;7ZbjK1g4JW0xLXaVAyqWjjOmCaH
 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
 q8DNvHgRRFbcnPzPhLFOgkhcH26tc2Y6PaCbg==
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 01:09, Clemens Zangl wrote:
> The number and size of the memory chips in DRAMINIT0, the memory type in
> DRAMINIT1 (SDRAM or SGRAM) and the PCI configuration in MISCINIT1 are
> configured using physical resistors on the PCB (straps) and latched at
> power-on.
>=20
> The OEM config table of the BIOS is generic and does not provide the
> board's hardware memory configuration. On a Voodoo Banshee with 16 MiB o=
f
> SGRAM, the table has DRAMINIT0 =3D 0x001798e9, while the memory strap bi=
ts
> are set in the register after power-on.
>=20
> Writing the values from the BIOS config table as-is clears these bits,
> and do_lfb_size() then reports 8 MiB instead of 16 MiB. Comparing
> DRAMINIT0 with the table directly also fails for a card whose straps are
> set, so such a card is booted again even though its BIOS already ran.
>=20
> Keep the strap bits when booting, and ignore them when checking whether
> the card was already booted.
>=20
> Reference: 3dfx Napalm (VSA-100) Datasheet Rev. 1.12, Section 4,
> Table 4.1 (Configuration Strapping: strapInfo0, pp. 50-51):
>    - dramInit0[26]    (Number Chipsets) <- strapInfo0[5] (VMI_HD5)
>    - dramInit0[29:27] (Device Size)     <- strapInfo0[15,14,6]
>                                            (TV_DATA3, TV_DATA2, VMI_HD6)
>    - dramInit1[30]    (SGRAM/SDRAM)     <- strapInfo0[10] (VMI_HA2)
>    - miscInit1[28:24] (PCI DEVSEL, BIOS size, 66 MHz, AGP, device type)
>                                         <- strapInfo0[4:0] (VMI_HD[4:0])
>=20
> The datasheet is for Napalm (VSA-100) as no Banshee datasheet is
> available, but testing on a real Voodoo Banshee confirms the strap
> layout is identical and the board comes up with the full 16 MiB of SGRAM=
.
>=20
> Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>
> ---
>   drivers/video/fbdev/tdfxfb.c | 29 +++++++++++++++++++++++++----
>   include/video/tdfx.h         |  1 +
>   2 files changed, 26 insertions(+), 4 deletions(-)
series applied.

Thanks!
Helge
