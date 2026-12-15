Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232C6606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ol+yEhJ9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 900E71120B3;
	Tue, 15 Dec 2026 16:05:44 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49E1411205A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 16:00:56 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797350454; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:GrNPfSTapTKlw8L18QPHoaRmpTF3
 f9T40qYzLYYbpHViKN/nwMYEmJe1g/LrxmH/HUj6dAOK8mf7VEFsPA/sQD8fFr58ukfYQYaG0li
 5eu30qqtvmoD3YBoX06bdmOz+ZBj8zI5vOtTORvIsaYWELXItfrrjo7ofYw57Y3F2p1NA6hVxmy
 RcBTsHSDrU6wLwTjrUAz8oLo2uvE91jYlMgKZDFLGymQ2Y0AwES/DCOwIhArv+vd6verPyKw9zh
 hUtCoUcQJulqCQg7S2hT8DXT5BhI/cR8zHFYOTADJKSLTuLquRJtQmwpXWMIFSZlAH+sOdAbSWp
 ughr+EcnCBHzrw==;
Message-Instance: m=1; h=sha256: ZRtLkYAt19NJ4imzsBD6aOF3lwTlLEJEQZeGHBjjskw=:
 NH4hRszhjIO/dLfndm6qHAttlLfiEOVuxHzdrsM5lnU=, sha512:
 gWhHltDKb9lnENe7RiP+tXaSV5e1jqyLPvNm+JocWtdxQkyfbLgHxIaUcDlMn1YSeMb17+uyC7Zvm/n1vQWMVw==:
 xdsqkwNVsBBJ9XlZMR5xvKXx1NXIUpekZNMs+VvpRQHT1cwqScLBVVsSyomPs4bABuZ+ZwdkhqADJrx5iBc3zQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797350454; x=1797955254; i=deller@gmx.de;
 bh=yg0TO+yPTM8Chbt3qc96QJ9NtgUyHaeL6CZ2SItUhoE=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=ol+yEhJ9it5irXMtuprgSGyYdN7fqOXY55w+7+1iNZzoUJcOL5SbJlvCtcu91k1o
 udlJSw5mJ/ibKp7vDb/sXQDVwOi9EUKjVTF3h9VlsiIl8nFI0ezOz+20ZP4klfLVU
 pOutdRKioSpDQb4yKNnmJBOnhENnE0R4IhOqtynOMdLzLYWyst/ywDSkl0Ja/DvZw
 EceRUJlQFzeUubabVM3V7oBmST1thpojr3iEUOmBuVXgXPpwDXCl+KJ9rKDsi3hox
 TXVqdWbLyLRf6oKDNkZDBfhX0FEQJZ7kJEaxwl+uaMFpJM+tNfwV3P0MyB0heRa0G
 Q0NQ1mVYeiF2q2V9mw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N3bSt-1yLoCj0EB1-010Yw0; Tue, 15
 Dec 2026 17:00:54 +0100
Message-ID: <bf22bacf-9c4a-4784-a65f-4271f2213547@gmx.de>
Date: Tue, 15 Dec 2026 17:00:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: arkfb: release the DAC after unregistering the
 framebuffer
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>
References: <20261215052610.37244-1-26031212453@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261215052610.37244-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:+tGbZHxarib6vX5sqLJdyfMiy6a/zaklZH+1KJ/JSnRt41uw7Vu
 TQZi2Pnic8GkOPjsaRXRz0TBAOIBuT9JGSf5o4dVDyH92t8QUGCjntFhSEmsthEoIXBE8gd
 IruuycI32lRLc7EE4MWI51NmZ/0LuTJg6/aC3tGRTayHb+mMNqDrYTSxV8bUhSws7s+vjYa
 ig3xFBRTmvTeiMotl3diw==
UI-OutboundReport: notjunk:1;M01:P0:jLGrQUTBpdk=;adFviXc7TasbjiTzZlBt92lj/t/
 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
 gW2t8MUWqkio=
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

On 12/15/26 06:26, Xincheng Wang wrote:
> Unregistering the framebuffer can call arkfb_release() through
> fbcon. The release callback still needs the DAC to set the display
> mode. KASAN reported a use-after-free during PCI device removal:
>=20
>    BUG: KASAN: slab-use-after-free in arkfb_release+0x1f6/0x200
>    Call Trace:
>     arkfb_release+0x1f6/0x200
>     fbcon_release+0x82/0x270
>     fbcon_fb_unbind+0x25b/0x3d0
>     unregister_framebuffer+0x2cf/0x350
>     ark_pci_remove+0x124/0x1d0
>=20
> Keep the DAC alive through unregister_framebuffer(). Release it
> after unmapping the framebuffer, as in the probe error path.
>=20
> The fix was compile-tested on x86-64 with W=3D1 on Linux 7.3.1.
> No runtime test of the fix was performed.
>=20
> Fixes: 681e14730c73 ("arkfb: new framebuffer driver for ARK Logic cards"=
)
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
> ---
>   drivers/video/fbdev/arkfb.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
applied.

Thanks!
Helge
