Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A2E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XCPtS5TX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C51F10E694;
	Sat, 12 Dec 2026 23:12:22 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6246410E694
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:12:16 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797117134; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:tf/BrQEFMXR3d4NFKoVv8zcisTtt
 wGoRi7GYHjGB2yeDLCw0CL5/o48v4a1OsBEt6UOq8PLRlf8vy2SkYzvrruZpmi8s9R4Rb6gFwQC
 crPuauXWWdMXHAiFwP6E23o/wDJkTbbhoK6rGMOnEzAdr5pPSgViVvfqwJfTyttT1344Eg2WDrF
 ImEkWy18sZX+VDxj85JWfn+KnYH8ppEBWVb4lYcGHIdgwP16CuF27xxd3CFN9YYPYFQ73RouaCd
 fbUCHQqzXo/ThVTvvRh6oPbnltEXi5bk9MIc4YphebYwYF0v6vpZG/Q7swu1C1EJWxJA/jHMRsZ
 9DbGoyr/+HhKXw==;
Message-Instance: m=1; h=sha256: PhmykFxSTLTMm9oWOKjaHmOsvb1K3rGNDwD3g+HkVeM=:
 Hsil4s/8rLmb6F1BE/d9TIHYwanLtSX/ipoyeCvWLdg=, sha512:
 iZEyGvSN5Gzk4osN8g5XuG6EIhiS73MIcqxiGpnrbPNWBMyxth7YuVAzC6WdIEFbBbr+zZzUVBCHOLtgiAaX9g==:
 dBrv15AD7stYhvBD6Fbmfa9fXefI+ObAR3LTbUkDt8AxXWbq4WotBwSOCk3V2hcvM9neJefAGI612oyKt3aL7g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797117127; x=1797721927; i=deller@gmx.de;
 bh=uyW2w3AuvX8A357LjvtRCDBSHrexedsF9Yu+yBNig6I=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=XCPtS5TXE0vSohiLeM5+bXf4+hdSC29rJJWR2JatfvtTRAMWmkq/PXOBYNSQkVyQ
 M8DOLN6wwdTLWAjxXuRWTiUqa0n0i2jfbxHQ/JPrAA7W4UL5W1dQiAG/H/tLufbN6
 iUqCgUxCFKW3y4gH2iU9SgFTlPvT2e9HG+3O9KmwH5A4BJYw+h6Oz+/jhjh1ffdWh
 RvUj9BcPV6q3VVDIy212S/+/gDIx6sQ4/+8seMdfXyRfAnBTFiSXn2dzkr4TJ2JiV
 qTr1iPh/OHdOAt6d4s4FA5XPiPkjN3mGnihu6q9tljNG+zfS1f+EiAqsMs1xuDNxB
 W1qzyaSnBUZ5tOOMnQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N4hzZ-1yb7In3Ru3-011m2c; Sun, 13
 Dec 2026 00:12:06 +0100
Message-ID: <78173fe8-7cbd-4561-9923-4b43c34db3bf@gmx.de>
Date: Sun, 13 Dec 2026 00:12:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vgacon, PCI/VGA: Remove vgacon with dedicated helper
 function
To: Thomas Zimmermann <tzimmermann@suse.de>, javierm@redhat.com,
 bhelgaas@google.com, gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org
References: <20261212201817.35330-1-tzimmermann@suse.de>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261212201817.35330-1-tzimmermann@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TitAIA/JKjlHr6BescqFRd2X1OFZ8x0x5mkimqTFW8CgJTOGuRV
 acIEWxAfm/7r4ka5tOUdsSUFS+8MhyJ7PVjlvlnG/7BKYd9o3IcMv0Fkzl0Ld3zMcfQt1sl
 OBlVHgAQM0FD4qDiYuxZKhJ8fVpzgRR3rupTNfD/F8fA2Y3hTnDEClWHeM0nkBzY22Hd7y4
 uYWWlJh2mPrPNtxyb+VaA==
UI-OutboundReport: notjunk:1;M01:P0:rDGivj1sH4c=;bsdj937Uc/6+XZE982Uxms0gwsQ
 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
 PgiTnO5uOD4o=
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

On 12/12/26 21:17, Thomas Zimmermann wrote:
> Add vgacon_remove() to vgacon. The new helper unbinds vgacon from all
> virtual consoles. Remove identical functionality in vga_remove_vgacon()
> from vgaarb. Managing the VGA console is unrelated to VGA arbitration.
> Adapt vga_remove_vgacon()'s only caller in aperture helpers to the new
> interface.
>=20
> Keep the removal logic as before: if dummycon is available, rebind the
> console to dummycon. Without dummycon, fail the removal. If vgacon has
> been disabled, do nothing and return success.
>=20
> The old code used to test if the given PCI device is the legacy VGA
> device. Now perform this test in the aperture helpers before removing
> any VGA drivers.
>=20
> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
> ---
>   drivers/pci/vgaarb.c           | 47 ----------------------------------
>   drivers/video/aperture.c       | 27 +++++++++----------
>   drivers/video/console/vgacon.c | 35 +++++++++++++++++++++++++
>   include/linux/console.h        |  6 +++++
>   include/linux/vgaarb.h         |  5 ----
>   5 files changed, 55 insertions(+), 65 deletions(-)
applied.

Thanks!
Helge
