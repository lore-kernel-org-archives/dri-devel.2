Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8F5606A6A0
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Q8DlaXPQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBE35113678;
	Fri, 18 Dec 2026 12:40:58 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C393113678
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:40:51 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797597650; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:dhYfeNkTlRFGnyDhvOoKL0iHJGFF
 1NMPKOBLoDQ3hw9UncXONSkA4gLI5YNzU+b2lF1XfSSlVOih5KvWKVDV2urfsYOfqIrON7n56cL
 A2E7kEUc2UwgauthifaQyyXnpCLnZpUAniZXqcCOJ4DJkzFSK7UIaqBe7hUMJGkLc4TJoVPOSnU
 UCeSWeKE/p0hvBcr/HUQnx4MsLKJ0atZE1+UvFJGqHR/1yyiQNetFfqHRFfY2DMVR/oK1yUeqY7
 i02Q7VH9dSqJp3K6gDpjEy0IapYtZ8/oOIkauMMOpLPemySYCfPTjYKi1fU/atH9oh+t5T2vSwk
 0lNlcWGdVi+5Zw==;
Message-Instance: m=1; h=sha256: KAOLr2iw09S1/Bs1ggVDvPgaEvruZw9pAAhM6TZW47I=:
 vcIBrqeg2Asn0hxJOdH41Uk+1bGDkbnid8Rbj6SqP1s=, sha512:
 cWHTLPKuDmNlqA5OtKD0S3gup+ICOnw0J72Xf8pG0J0iYCyF8hziyX0TghlD61MDvvVRQw6KY49FS26BGo1EiA==:
 t6oADVoHcJWfIEgZ2YXqWy/7HVnh7YqjgvhOr8h4zlEv69uYVkpbC6BRSU+ffeW5+HGpU/ngkip6lzcoM4iCbg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797597642; x=1798202442; i=deller@gmx.de;
 bh=opPEiK7ldvQX8NpaYk+e7rOh378vOvgVcex4h6s71kg=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Q8DlaXPQdmeEkTRn5VJeTmXhouzVdgSVNxNRtAePGaQEnP8dLs6aVMHZ0P1RaYL6
 txGA6jGEGBvdqCD6vi8CAHbDdWrFJJG/Omzlti0b1jAocNvhOrdAD0/UIdbxQlE0f
 0o690EsB+oB3hxLKB/F4/QyQEuX66VYuT8llc3WZFTRy+1odkhYKt5tuB4O0rWgOQ
 6LbZ4x7s/3OaiYyIntT1nkERegmdbo5woodOVxKm+ZMLJRc/LPcN/lJ/l2bIB0C4f
 FskuP6svd/SU/vFgq1BRN1r9HmeCNKof0p7xnY6IwibsWfkyHMTbIlC3Ip2xTlVcQ
 k1V7Po4evlgApmY36g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mt79F-1yXS8B0Rkv-013iRo; Fri, 18
 Dec 2026 13:40:42 +0100
Message-ID: <d0b2692d-b84c-4254-9e96-5343d9edb416@gmx.de>
Date: Fri, 18 Dec 2026 13:40:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: viafb: deallocate cmap after unregistering
 framebuffer
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
 Florian Tobias Schandinat <FlorianSchandinat@gmx.de>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>
References: <20261218030353.198907-1-26031212453@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261218030353.198907-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DEW2j2mF7eICOmKdAJMe1DDgYxQBqCgwmzikTsLVmgdY3zB2WD5
 snd1O4phXmDmwP/jsGStFHgVmnMqpeZeD7hNOT0rwYugJ7WDvRQR0+Hnj8IAfEtP4wv4xWO
 YeNMkRPTIX01WARJDYghwty4UBtZXQVXQePN9wDiwqc7qGAiv/cg4Uvgl1c0x/1GguyP3Ha
 Kedr1x7iIJ8Z/cLwskfRA==
UI-OutboundReport: notjunk:1;M01:P0:nS01/oEwhxg=;iOL8YsqIauDLn6dO/PoGUp9MeK+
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

On 12/18/26 04:03, Xincheng Wang wrote:
> In via_fb_pci_remove(), fb_dealloc_cmap(&viafbinfo->cmap) is called befo=
re
> unregister_framebuffer(viafbinfo).  Because fb_dealloc_cmap() frees and
> clears info->cmap.{red,green,blue} while the framebuffer is still
> registered with fbcon and sysfs, a concurrent or teardown cursor update
> (for example via store_fbstate() -> fb_set_suspend() -> fbcon_resumed() =
->
> viafb_cursor()) dereferences info->cmap.red[fg_color] and triggers a NUL=
L
> pointer dereference:
>=20
>    KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f=
]
>    RIP: 0010:viafb_cursor+0x5be/0x16d0
>    Call Trace:
>     viafb_cursor drivers/video/fbdev/via/viafbdev.c:825
>     bit_cursor drivers/video/fbdev/core/bitblit.c:367
>     fbcon_cursor drivers/video/fbdev/core/fbcon.c:1434
>     set_cursor drivers/tty/vt/vt.c:896
>     redraw_screen drivers/tty/vt/vt.c:1010
>     fbcon_resumed drivers/video/fbdev/core/fbcon.c:2634
>     fb_set_suspend drivers/video/fbdev/core/fbmem.c:685
>     store_fbstate drivers/video/fbdev/core/fbsysfs.c:372
>=20
> Move fb_dealloc_cmap(&viafbinfo->cmap) after unregister_framebuffer(),
> matching via_fb_pci_probe()'s error path and other fbdev drivers.
>=20
> Found with syzkaller in QEMU.  Compile-tested on x86-64 with W=3D1; not
> runtime-tested on physical VIA hardware.
>=20
> Fixes: 29b619fae69a ("viafb: viafbdev.c, viafbdev.h")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
> ---
>   drivers/video/fbdev/via/viafbdev.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
applied.
Thanks!
Helge
