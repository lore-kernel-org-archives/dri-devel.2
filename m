Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767FC606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XAKP13Dr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB03210F701;
	Mon, 14 Dec 2026 15:04:17 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C406F10F70D
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:04:10 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797260649; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:TlEENmHxiFLxI5+jsq2lq3TOSHlk
 vVtg2GHUxt1W46QyP1EgHKVwzl3QdSg5GgiqoEZnAUUOH5w0tprDP7lVXJIY5qOdP2rNMfDXcDt
 eEzi35Pz70jJ184/oBFhUERgpGmQ3SPr1UVPZxgcseJRyOnoavQGqif+5YsJSEngTFDA/e9x0BJ
 iHk24QfmXjhlHF0I3AM5QWbHestO7mvxHqxvHoQyrJdnp0x5nCUOEbO5exe12IisMWwy/3CAG3U
 NwsaMPPXKr3lH1oLbqqa5AckNE45NB+6akOQJvFb/IJEo6GIimBgNtbdu7pwYfq7VKaYffeqd8I
 EtvvJ8V0L6DW7w==;
Message-Instance: m=1; h=sha256: 8XYNlKX5PA/JOqFPCwp1aSfWdxknEesEav4l55h0WR8=:
 5OZuoXwMGcu4YPKfgx3arqChjhZdYsaEEFDr7zGvMtk=, sha512:
 /9HChfPHH4Fi158lzRoSQNNqxSGhi0PfI1JQXMcg+C1711sq5scnpz+JV9i0BSnCOiJ8ymKMEgoBWcqTR0uDlA==:
 GpaPnG7j4/3Ji3GfT1UlrnCjmh73pPQ8AGCxegb4mGsHUqw8rZEpSe/LTcLFo1VIU23BLlig00wKoVIhtR43uA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797260638; x=1797865438; i=deller@gmx.de;
 bh=Ab6dKyq288OJYetfeIVfOXDyOVT6IMN9MrizNqanMK8=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=XAKP13Drh4+Ar8k5pirjt+cXmJuxQREDvfU4ef3DbTHzABv9EXBwuka20PwugtGV
 BmgW3k69eo4qn2uz4bHB3QXIOowkUnrS1hBddKEnrwNFnoKKjEeaFbrQ3uw0UCei6
 Xe+PS88AM40LuTad+RCF8d9TSLpCAye8Dgukh2Qv/JsHmiSyUpMdXNYXiWxY9nVLZ
 RNOyUbKjZzuOrAnLdwMuMJiBEmGjlmvy/p7qR3hQFAiVpFnIM2qAthcLyYOFpv2nQ
 GG6dWu4/wX44X5SU7DHBnevMgkWXhFVWhbslRBe/ZmScusXHSdOXyuO3Ob7oy+r3w
 1NHC95V2/tXO/7bSIQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mg6Zw-1yKjKq05dO-00hbLc; Mon, 14
 Dec 2026 16:03:58 +0100
Message-ID: <e8122742-64aa-4406-b228-845cf90fabab@gmx.de>
Date: Mon, 14 Dec 2026 16:03:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] vgacon, PCI/VGA: Remove vgacon with dedicated helper
 function
To: Thomas Zimmermann <tzimmermann@suse.de>, javierm@redhat.com,
 bhelgaas@google.com, gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-pci@vger.kernel.org
References: <20261214132504.27275-1-tzimmermann@suse.de>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261214132504.27275-1-tzimmermann@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:EZNF2EolYFY9CQfHyLhrWFI0KMUJvSqmRoRzcrDDzBiYNuXgg3S
 k9dkwJSM6fdZ1JvntkpArb/MXBEPF7KR3+uT5khWkZ915ZFQ/9duQnv4aRNtd5/xvuIWKjG
 e1O6VnHKJ6wMj6i2TXPDuaQqBkY3v7w8F2ypGAyP5cAUbFbmV9ELh6Hv4lm6mcuZmfykabu
 iOGn7bHU5OWPcUzhl0+tw==
UI-OutboundReport: notjunk:1;M01:P0:U2+vhSEDrvM=;H4Rpw6N/MF7J3ODQvi9vAm7AIjD
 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
 tjDf7AZt3x6M=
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

On 12/14/26 14:24, Thomas Zimmermann wrote:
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
> v2:
> - vgaarb: no longer include <linux/vt.h> (Sashiko)
>=20
> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
> ---
>   drivers/pci/vgaarb.c           | 48 ----------------------------------
>   drivers/video/aperture.c       | 27 ++++++++++---------
>   drivers/video/console/vgacon.c | 35 +++++++++++++++++++++++++
>   include/linux/console.h        |  6 +++++
>   include/linux/vgaarb.h         |  5 ----
>   5 files changed, 55 insertions(+), 66 deletions(-)
applied to fbdev git tree (& dropped v1).

Helge
