Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938FD606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=qVurU5/0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 072F710E2FB;
	Fri, 11 Dec 2026 17:47:46 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDFB110E2FB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:47:39 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797011258; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:LWxxWbb4mQDw3W9FWu2ONeyPCMMM
 Oq4sSAj+2clka+tmplMTExCXggrBy3DaFNJPiXkcnEr3+brv/UxylnpV2RgbZDBhOsKRc7Oxckv
 6Lt365RZ47Mf5+XQ75JSRRWjMvYpUxBfkw0DKD9MOv3Tu8Um/iRiGH8Ljclv83/BdtaBxk2YI7Z
 8iJJbTxBoj7LSmlHVNqjFPClLZAItXmPiMwv+FpZ5NW/C0/KxzPjwJeNNVO1Fqyr83wlTiVQlZO
 XC7zQFVVHNm/8aZpMMdc6MU3ZZGaI9QWl/jjhxMtloWarzLIJUMfMCdTB3Nj6ov9VP5p6MK0a8i
 PlfMuwpl4tNsgw==;
Message-Instance: m=1; h=sha256: fDVpETIleqsvvQw+SBsBkySe3fKExW0tKixN0nfcCSQ=:
 cvTZmyKqxlAoa4HYbmKPHvIB8fjdhuiKz7ByhDxbqwI=, sha512:
 sZTL8K7HIawhehsCjt/P2q3cZIx/E/SjgYj+hCPf34M9WlaCqizrXgDvS7QIIXfZFZ+vdG2KYjRhORjv5v4fag==:
 IQBhLN/i3qsPFAS07DoaFL12RhQfT2dZ0tSh0ffaxBzhUkJdYf9JZM7/PqXA5dyG5PsOT4SOuJ4EetOgORllqQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797011258; x=1797616058; i=deller@gmx.de;
 bh=kCeHCy43utd4Pn9YGNixz8f5ALwmJcMl2Ee5xQIvjY8=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=qVurU5/04lVftwki1tDvt6YfgGlOUJoGbWbAi2sVEHp7+9Ad/2yrstdyiwX9sRPC
 c6pp/E+a+ygh7cXF08JGsAoGQrHWWNL9hfiAlUSkg/q9f1Rz8LU5DoQgtmofD1u6T
 eC3j3sofw4ZPLH1Wub+zX45vDu1Hc0froGEAtZ6zx1UnHZJqAKoHT/NJWTDO4Oy2e
 5nuoTGNrxoeFduNBxUz87eIHPC47RiZusH77eeR4HRCoSXS9xylo7ZksBIbh6Cg7x
 O7/PA0sYl6iX9uaHbrI17uE8vmOK6zeMD+vbskbL3TTMFLHjW6Em5v/fhZb0jckG7
 GR8H9tQfRPgoARZZEg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MQvD5-1xp2lC43pH-00O1Yk; Fri, 11
 Dec 2026 18:47:38 +0100
Message-ID: <1309f57a-e8ab-412d-9dba-751a7ffe2e04@gmx.de>
Date: Fri, 11 Dec 2026 19:12:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: s3c-fb: initialize the vsync waitqueue before
 requesting the IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-fbdev@vger.kernel.org,
 Jingoo Han <jingoohan1@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261211091804.555038-1-yuanfuxie@stu.pku.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261211091804.555038-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:PnMkS53is+8SycS+TrG2zrKw6af6AWGKAjh3bpCFTwo+IwUkCF7
 XfHypX0I+RngiB0tJD50AjY28AjcnsgE9a0FNyjnOJZn8pZVElLccfvGCbkcDHJ9pvr1qOI
 THyktkthmkWCMTaBWgGsquWZ0GKcwRNrSJzLwN1TwfFbb7y4k3E253Yw93GUx8IgVQCecg4
 RU1bKVlsMSoAuKnoa4Uwg==
UI-OutboundReport: notjunk:1;M01:P0:a76o5zNvJb8=;gNldWUU4ACLOam1+gJ5Iay1rkAf
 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
 xYDMqXv7x3tIIja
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 10:18, Yuanfu Xie wrote:
> s3c_fb_probe() requests the frame interrupt and only later, from
> s3c_fb_probe_win(), initializes sfb->vsync_info.wait.  sfb is
> kzalloc'ed, so a VSYNC interrupt that arrives between
> devm_request_irq() and the first s3c_fb_probe_win() reaches
> s3c_fb_irq() with an all-zero waitqueue and wake_up_interruptible()
> walks a zeroed list head in __wake_up_common.
>=20
> A display controller left running by the bootloader splash or a warm
> reboot makes the interrupt pending when the IRQ is enabled.
>=20
> Move init_waitqueue_head() to s3c_fb_probe() before the request and
> drop the copy in s3c_fb_probe_win(); the waitqueue is per device, not
> per window.
>=20
> The crash seen when a pending interrupt is delivered during the window:
>=20
>   BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>   Read of size 8 at addr 0000000000000000 by task swapper/1/0
>   Call Trace:
>    <IRQ>
>    __wake_up_common+0x62/0x110
>    __wake_up+0x36/0x60
>    s3c_fb_irq+0xbe/0xd0 [s3c_fb]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    </IRQ>
>=20
> Fixes: efdc846d2f71 ("s3c-fb: add wait for VSYNC ioctl")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/video/fbdev/s3c-fb.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
applied.

Thanks!
Helge
