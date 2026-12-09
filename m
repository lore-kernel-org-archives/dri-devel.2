Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB5F606A33E
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Dgs7NnYt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9DEA112387;
	Wed,  9 Dec 2026 15:28:47 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0CF211236E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:28:40 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796830119; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:YpbvlfRUNUEAx9saQZbLY1BgPPt7
 Swni5za3YsiNbBp2fSs9u1V5wPwjn6juP47PhSG6uDrCehciKf2E6JfJS/j89dy+G7qiS1/tfuo
 2nqSY2Pm0y90V+aLbRaqGf3f+2hPOC2yPdw95Me2ToutGZHskmoLxGGOeKu0qkKYEsp1RpeZS9Z
 IS3Qi1zofwKcay+JZxhoye/K9wYT3zJDd6cGKrmt1plUiLcWPpvp07RNcY1mz/0tKa6XFaUUaPs
 JiumdFPlycxq1MoOqomn6raUf2M6l2v0Gf8DbS6vHmHg9EuLoM2nU5B4IPZQFn8jNamkvwurRJT
 GVLatAeil9uTKA==;
Message-Instance: m=1; h=sha256: vSmVCEZ/XIgb4HzPun40tn8rTcBdTf9kt8tHsQ/m74w=:
 v1Fj4j8rJEd6qR9OQY/lB7h9QytQ/nfb/Tpg8WPLdfs=, sha512:
 F607/e+IY1tSwZ7Y59yA8DtDsXnMgO+f7JakFGiE3VLp0itGaYDh94PIH0VOsB6WKKcbwCCxWC157QFrDUMmCA==:
 QXE/ebVBhDTVWU/C/4x7vtGDPiys4E3tGhfdo3i9NJ9RIChunv1d0iKqThYWO4EBOpSO7Yf6mKX64Gn+tGY8mg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796830116; x=1797434916; i=deller@gmx.de;
 bh=u3cJ04RnNBY68ypN/ROMbF5EWSPakF5Q3m8tlBs+5ns=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Dgs7NnYtPi+mx3vWmO6mE08jqPVkbqlBE9R4tkoDQwoy5MPSOf2HvE/E3pS7ggIh
 27mPjiaaQnL6bY0Fxdq0ftDqODZKucVaXigfhslMYA3AYwO3tykDgWr2QLjLdqFrF
 4IxGMZV6BQvUCgWuJZ8Lj5VL9MeYQphW9xiypvUSAIxM/bMypXdFZS6f3wURWcHq4
 fU10NSwOwR0AahIszAAuoa7d7Nyi/A/hdRYnI0d0ie4ro+DnMilsIwe/4LYE1v+b1
 Zg5ViJ+GMM53JwlZgojsonN0RHI4vVzYBypoIysFcIlU3cQc3FZqgSGDASpv5+oZJ
 prQd6VIsaDjLH+NfSQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M9FnZ-1xYH3r068F-00GGME; Wed, 09
 Dec 2026 16:28:36 +0100
Message-ID: <652939ef-67d0-49cc-880a-4e11e62cc094@gmx.de>
Date: Wed, 9 Dec 2026 16:28:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] fbcon: Don't change shared blitting state for hidden
 consoles
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org
References: <20261126163150.91355-1-tzimmermann@suse.de>
 <20261126163150.91355-2-tzimmermann@suse.de>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261126163150.91355-2-tzimmermann@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DjtERuj5unhEy5vaA1q3gkN61XqU584xW4K271uZr2CdBBQaEfy
 iVj3n0AzpkUzrlp8mj+qASfX9HQ4bDn20bkbKAdcno8CliyTP8VRDXnNbSrDs2rK90ayEFe
 PPyGt1Ccqfp6MCPARVHVSoSd5Rcm89lYA0cpqLeveV3dZe0ImK/qs5vUrEQ8Jl0U8v92+zB
 nTPfX19bpQxKd3FNcPmSQ==
UI-OutboundReport: notjunk:1;M01:P0:Zf2B65+lqfo=;LpUossFDNMp5H9wxkEEM9qEC8CO
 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
 rbU=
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

On 11/26/26 17:23, Thomas Zimmermann wrote:
> All consoles on a framebuffer share par->rotate and par->bitops.
> fbcon_init() calls set_blitting_type() for each new console, which
> resets both to the new console's rotation. If the visible console is
> rotated, it then keeps its rotated rows and columns but draws with
> unrotated bitops. The next cursor update or scroll writes beyond the
> framebuffer and oopses, e.g. at shutdown when plymouthd opens a new
> VT:
>=20
>    BUG: unable to handle page fault for address: ffffd2ce80bd5000
>    RIP: 0010:sys_imageblit+0x707/0x7e0
>     soft_cursor+0x1a4/0x250
>     bit_cursor+0x3ab/0x550
>     hide_cursor+0x27/0xb0
>=20
> Only call set_blitting_type() from fbcon_init() for the visible console
> or when the fbcon state was just created. Compute a new console's rows
> and columns from its own rotation instead of par->rotate, so that it
> doesn't inherit the visible console's geometry.
>=20
> Tested on QEMU with console 0 rotated by 90 degrees. Other rotations
> and rotate_all are untested.
>=20
> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
> ---
>   drivers/video/fbdev/core/fbcon.c | 38 +++++++++++++++++++++++---------
>   1 file changed, 28 insertions(+), 10 deletions(-)
series applied.

Thanks!
Helge
