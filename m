Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6447A606A334
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=qLuXBC8n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5FA210E84E;
	Wed,  9 Dec 2026 16:05:21 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 655C010E84E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:05:15 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796832314; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:Xhy80PwX2eymWsmCJC6zqnrJNTwZ
 gl5JeNB27v+HMGyNwDo/6lz5b/Hh2QuJAHb8PRG0iktzLA7/j3szdKeHEbzamCjrb4AAIiLOL7b
 8iUR1f+abXzyriZ44+0QPiZh+ZqEznnmvS8LhOzE3+4CKPuZii36iPr+CTCwuAi9KfF2sRj/cMS
 5PO+2DWFlU4vKNYpY0Xk8x6Eyz3WFm3aL/MJEjFLDa4KLU2e1Kmszp2KfOX40gQ0sSUZa0kfycl
 6ByZSTyjOVVnd/wjOAf8zqbHmQqUeYNssK7IFYfO1WAC6CyozlVoVtzcaDzyXxvfMNjX4uMZsLK
 /kpVkt42yqj7Ow==;
Message-Instance: m=1; h=sha256: O61DBDrUUORtbuWNseIA7H3mF4jiOennvnYccOxMCa8=:
 w28rvP/vLdOAWMHblbSdkDZvnriJQVAUpM5+PSJzO+k=, sha512:
 ltH8EzBYMx5fTRNblSrumivucZTV1ipPM/ttxMWA7ybviBpgiN0fF3gMr9975gE/3tKjS7hT/abaVCrsSpqobA==:
 VAID1WBz8RmeClHpOI5V1EPcQpCSRPjEPQ8zGGpT8m+ZKO3+XxFevmyngo9dIFIiRvYCu0C9c/Hkp10Cdqo1rA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796832312; x=1797437112; i=deller@gmx.de;
 bh=g4ju4NAhuq5LWVHrDU+S+8MPNLUO96Xa2+kRKQo1NL8=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=qLuXBC8n+GUuMmQsG6+Asml2nriKKDpClrIHYveqzekFkNZboqQiQyvRLFNBbffV
 YQf0pgHVpGC/VwPFPDLzGuRZ2VXyADLCGNAvbAqNKUzzSvTWrnDwvH+owegyiD5w5
 g+QcoXAb2VGxfgKNgf9fzeynTeN532sZQ0ucoETHyjqf9r2rU63w/iMm+60AxJmbB
 //aTrNyNmNpbb00sY6+sveDt5RejbEIw7eVZOm4c5bsTIRdKWda4cIJdGTCUhVHZr
 MzFprjv0sy5lsBQW96RxZ7PWI6LjydEbksfo+ge9Xc9BJg6kUSnXlWEjkUON21FnU
 hS/qK91wztdNSIkxiw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MdNY2-1yAez22MHQ-00lUSn; Wed, 09
 Dec 2026 17:05:12 +0100
Message-ID: <3f534550-c42a-4a11-b5ed-5492e3878b7a@gmx.de>
Date: Wed, 9 Dec 2026 17:05:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] fbdev: cirrusfb: Fix overflow in the video memory check
To: weidongw@illinois.edu
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Krzysztof Helt <krzysztof.h1@wp.pl>,
 Zijie Zhao <zijie4@illinois.edu>
References: <20261201-c4-n053-v2-1-e18ac50a32cf@illinois.edu>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261201-c4-n053-v2-1-e18ac50a32cf@illinois.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:R7fUJAPMwBwDplNo+ihbMdjGbJO1TilzkQ3YRVJiDRv+vobGzVi
 D2wepK3o5pUC5F4HPWwe1/8qGo3oJApdduQLVCEkAi77sbBSV00TsGiHUtrBikPDVPDwPrC
 GI1PFWMyJjesKkaKInDtZSeS4xdzM5NLehy5gPepexP7oLEtBmwj+NSAwLsGZUiPF3eo5pO
 KLreLIUyvOaE+RQMYo7Jg==
UI-OutboundReport: notjunk:1;M01:P0:oh0sLVc4I8Q=;wnt6/kEDGmgGi+lqnPLxQrdxdAB
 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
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

On 12/2/26 04:45, Weidong Wang via B4 Relay wrote:
> From: Weidong Wang <weidongw@illinois.edu>
>=20
> cirrusfb_check_var() raises xres_virtual to xres and then checks
> xres_virtual * yres_virtual against the video memory in 32-bit
> arithmetic. fb_set_var() checks the product for overflow, but only for
> the values passed in, before the driver raises xres_virtual. A mode with
> xres 65536, xres_virtual 640 and yres_virtual 65536 passes that check,
> becomes 65536 x 65536 here, and the product wraps to 0, so the mode is
> accepted on a 4 MiB card. The framebuffer console then draws far past
> the end of the video memory mapping.
>=20
> Reject an xres_virtual above 16384 and a yres_virtual above 65536, which
> keeps the product below 2^30, and cap the yres_virtual the driver picks
> for -1 ("use highest possible virtual resolution") at the same limit.
> The yres_virtual limit is above 16384 because at 1 bpp a 4 MiB card
> holds 52428 lines of 640 pixels, which the driver picks today.
>=20
> Found by an AI code review agent. Reproduced on x86_64 under QEMU with
> -vga cirrus (GD5446, 4 MiB), KASAN and video=3Dcirrusfb:noaccel: the mod=
e
> above was accepted and fbcon faulted in cfb_imageblit(). With this patch
> it is rejected, and 1024x768x8 and 640x480x1 with yres_virtual -1
> (640x52428) are still accepted.
>=20
> The reproducer, fix and changelog were drafted with AI assistance
> (Claude), then reviewed and tested by the submitter.
>=20
> Fixes: 09a2910e5464 ("cirrusfb: check_par fixes")
> Cc: stable@vger.kernel.org
> Cc: Zijie Zhao <zijie4@illinois.edu>
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
> ---
> Tested on v7.4-rc1 (05441d697f7f), x86_64, KASAN, QEMU/KVM -vga cirrus
> (GD5446, 4 MiB), video=3Dcirrusfb:noaccel. FBIOPUT_VSCREENINFO:
>=20
>                                         unpatched           v2
>    65536x128x8, virtual 640x65536       accepted as         rejected
>                                         65536x65536, fbcon
>                                         faults, panic
>    640x480x1, yres_virtual -1           640x52428           640x52428
>    640x200x8, virtual 16384x200         accepted            accepted
>    640x200x8, virtual 16385x200         accepted            rejected
>    1024x768x8                           accepted            accepted
>=20
> No KASAN/UBSAN reports with v2; checkpatch clean. The code is the same
> in linux-next. The reproducer is not attached (AI-found issue, see
> security-bugs.rst) and can be shared on request.
>=20
> Changes in v2:
> - Bound xres_virtual (16384) and yres_virtual (65536) instead of doing
>    the multiplication in 64 bits, as suggested by Helge. yres_virtual
>    gets the higher limit so that 1 bpp modes that work today still do.
> - Cap the yres_virtual the driver picks for -1 at the same limit.
> - Fixes: 09a2910e5464, which added this check (pointed out by Sashiko).
> - Shorter changelog.
> - Link to v1: https://patch.msgid.link/20261112-c4-n053-v1-1-1e45ef75304=
c@illinois.edu
> ---
>   drivers/video/fbdev/cirrusfb.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
applied.

Thanks!
Helge


