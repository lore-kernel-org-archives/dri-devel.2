Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A823A606A332
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=QGWl+dH6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 167BB10E8AD;
	Tue, 15 Dec 2026 13:26:13 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B5BA10FEC3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:26:06 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797341164; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:oz7br/2WmSTQmblS1GhCDgw1MQHa
 oHqzT8sblZxgg1fYwLs/Qz0Q6ib/yXxdwqnmRwvU3Voxbd38EVLGMfwRZsnzNK7rjSSWzCU8oij
 J9j25rlK7eZ6+6Pa9TX1I8orJdW1cj/+oIYGKLBFlK7fui20uJwhGbwvKJh5+GkOw2X7gwVsjgR
 QJT+poh0YYVTlr6NMdX53CppiF1xm85EUsYjho+Md2Om31hETxBMzY4q4rxivCxS2YMfrtaC7RV
 ilQ3NIjQjaXEzAcTfzLR5ggTfcX7JnSnD2yd82EkoVbp/rVEpeGTZzG5rhhvgq+ltAIS59XADaI
 XRkouNDfFhCaQw==;
Message-Instance: m=1; h=sha256: v7x2NjkngIx9gCaux5rch+cUn8/jm7dmo9BXLmeXR5M=:
 bdlTUXRYukhqdGTz4CI7g4w2JVAbTqRCO2sZZGmXo5M=, sha512:
 E7MeFI164mXWBUGRiIGZbKPRnaJXESzk5TlxoP/dVdVVOnf76g26p9eadFL+GCOoFCaK99KLgelzZO/nidnX4w==:
 e5a5oFLqztGyj1nYHKIqfJDzI4XevSQJMn9fxOgTr+O+UBvyTHEau3pPZ8NYJ0tLcSB5bJroPHSt7h1STEystQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797341164; x=1797945964; i=deller@gmx.de;
 bh=sM7fViDUHUe59ettYNInQmjcec1O0d2m/ZwG/Q+WjOY=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=QGWl+dH6Mako/x58JlO6CqF2AJUz0iPhuHjpvb5ggMq7SeKNPH7F9aBsZ+L46sHi
 qDWAOkgx6ty9KUEND9G637WR18e3vc/V6C2uLdgtS7O7b7zFuOKYvzsEHLC5a6Ur6
 Xy8bdfA3TvIo2HbqIxQgW6RBNpiYtykCSFZMrs4a3lRt/NpUHTrMNHqOyrSgTxdyf
 WzQ86uDpqjVVPhLx5g5vwYIt9VO3fgi7+6OqZEcDIujS5mt9Wr8u+UR3EiKmoROOk
 O94prWAkClcAS9jglUF/El4vnt+/b1vMZcHYg8JvFJ1MfEl9oQh3G7RJqZvQ7W379
 N+VSFZxjVm1TXZa99g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N9dwj-1yQpUv2Qlx-00vxW4; Tue, 15
 Dec 2026 14:26:04 +0100
Message-ID: <c6783f60-426a-43c8-b14d-7ed96f48bb1e@gmx.de>
Date: Tue, 15 Dec 2026 14:25:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] Revert "fbdev: matrox: Convert to managed PCI and
 ioremap API"
To: Shuo Qin <23159100078@stu.xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Shixiong Ou <oushixiong@kylinos.cn>, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>
References: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261215110125.86926-1-23159100078@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:NxPdi1bq724Eto4gP1u/rvXIfJNkujbeV2CsTROZW312Sluk1LJ
 S6V4CEx7iZdw9h2w2s0WcEk1S6IOdBDGmKwHnVrRV2VUUwVFSoi5PsqmioHVWjcYpiNj9ZM
 iTdeARWAKJKe+ldJW5YgACxySi3QjwLAydlGECIlXPo08D+AvS5NG0HCc6calV1A1jQZX1l
 gJ42rft7DMIEF0JOfJpKQ==
UI-OutboundReport: notjunk:1;M01:P0:N4sikUpF20g=;MirBpdzYm4N+quoOCN9PN5mjeED
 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
 uWaRl3lWBzVq2nR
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

On 12/15/26 12:01, Shuo Qin wrote:
> This reverts commit b2c3a91e2ba88aa3d671265c79b5eb321f96ed1e.
>=20
> matroxfb_remove() marks the device dead and defers framebuffer
> teardown if either display head is still in use. The driver core
> releases the managed register and video memory mappings as soon
> as the PCI driver detaches. A subsequent console redraw can then
> access an unmapped address and fault.
>=20
> Restore explicit management of the mappings and memory regions
> so they are released during framebuffer teardown. The next patch
> restores managed PCI enablement separately.
>=20
> Fixes: b2c3a91e2ba88 ("fbdev: matrox: Convert to managed PCI and ioremap=
 API")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/20260813130207.C1F8E1F000E9@smtp.kernel.=
org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
> ---
> Changes in v2:
> - Split the revert from the PCI enablement fix as requested by Helge.
>=20
> Please take both patches together. This series addresses the premature
> unmapping on detach. It leaves the driver's deferred region release
> and existing userspace mappings unchanged.
>=20
>   drivers/video/fbdev/matrox/matroxfb_base.c | 30 ++++++++++++++--------
>   1 file changed, 20 insertions(+), 10 deletions(-)
series applied.

Thank you!
Helge
