Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD46A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MYYClgur
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4321B10E596;
	Tue, 29 Dec 2026 17:57:57 +0000 (UTC)
Received: from out-226.mta1.migadu.com (out-226.mta1.migadu.com
 [95.215.58.226])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10D8110E596
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:57:50 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=chmj6S1aEny3QqsiuWcyEiq4TrMbjGSeZdsf3RNcXRc=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798567068; v=1; x=1799171868;
 b=MYYClgurGLSeHn7DrciuC1unSn6IxtuZQ+wEFZ8z+Tw77QjnweXuc5YbsV0cA9ZDKoIsq7Eg
 renYf56B9rnGN+DP/Lb0lsJ/CDHeojeN2PAE+bbCsKUwIXY8Y+HOyMSEBBiNWOZJZaHLb9gYcos
 TkI2dlvrBAkS3yKYzZJK546w=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id c7d9f1d950c09c18;
 Tue, 29 Dec 2026 17:57:48 +0000
X-Mizu-Trace-ID: c7d9f1d950c09c18
X-Migadu-Flow: FLOW_OUT
Message-ID: <bd836e2d33acd3c329e26c4cc489d1558403592a.camel@linux.dev>
Subject: Re: GUD: introduction and an idea for used Android smart devices
From: Ruben Wauters <ruben.wauters@linux.dev>
To: Helmut Gruber <hgruber@gmx.net>
Cc: dri-devel@lists.freedesktop.org
Date: Tue, 29 Dec 2026 17:57:37 +0000
In-Reply-To: <ema6cf7e89-a497-4f4c-9742-c2558f2237fc@gmx.net>
References: <ema6cf7e89-a497-4f4c-9742-c2558f2237fc@gmx.net>
Autocrypt: addr=ruben.wauters@linux.dev; prefer-encrypt=mutual;
 keydata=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
Content-Type: multipart/signed; micalg="pgp-sha512";
 protocol="application/pgp-signature"; boundary="=-UyjpqpzkUeiIx/ra4ubG"
User-Agent: Evolution 3.60.2 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--=-UyjpqpzkUeiIx/ra4ubG
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-28 at 12:35 +0000, Helmut Gruber wrote:
> Hi Ruben,
> my name is Helmut, I'm a software developer from Germany, and I have=20
> become quite a fan of GUD. Thank you for keeping the driver alive.
> It started with GUD firmware for the Thumby, a keychain-sized game=20
> console with an RP2040 and a 72x40 OLED:
> https://github.com/1linux/thumby-usb-display
>=20
> Plugging it into Ubuntu and simply getting another (very tiny) screen=20
> was great to see. A GUD driver for Windows followed. It behaves like the=
=20
> Linux driver, so the same device works on both systems.
>=20
> To be open about it: the code for both was written by Claude AI. The=20
> ideas, the direction and the testing on real hardware are mine.
> I would like to stay involved and help where I can, for example with=20
> testing.
>=20
> I also have an idea I would like your opinion on. Many used Android=20
> tablets get thrown away although their screens are still perfectly good.=
=20
> I would like to give them a second life as a fast second screen for=20
> Linux or Windows: plug in the USB cable, start an app, have a second=20
> display :-)
>=20
> It would probably need some changes to the Linux driver, so I would=20
> rather ask you early than turn up with a big patch series. I would also=
=20
> like to know how you feel about AI-assisted patches for GUD.
>=20
> Does that sound interesting to you? If so, I'm happy to send more=20
> details.
>=20
> Best regards,
> Helmut Gruber

Hi Helmut,

It's great to hear people are interested in GUD, I love hearing about
things you came up with for it.

I believe the original creator (Noralf Tronnes) had the idea of
potentially using android devices as a second screen with the GUD
driver (potentially over USB-C), however I don't believe the gadget
driver ever supported this properly. While some host driver changes may
be needed, I believe the majority of changes will need to be in the
gadget driver, which is not currenly upstreamed (though I do intendo to
work on that as my next task).

Regarding AI assisted contributions. The Linux kernel as a whole has a
policy for AI assistence which I suggest you read (found in
Documentation/process/coding-assistants.rst)

I will of course highlight that AI-assisted patches are subject to the
same scrutiny as fully human created patches. Please do ensure that you
thoroughly review any output of AI tools to ensure that it both makes
sense, and conforms with the standards of the kernel. Ultimatiely any
work submitted is your responsibility, whether it is human made or AI
assisted.

This being said, I definitely do welcome contributions to the driver,
as improvements always could be made, and getting it working on an
android device would be a really cool addition

Thank you

Ruben Wauters

--=-UyjpqpzkUeiIx/ra4ubG
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQLIBAABCgCyFiEE3obNNdPQ9V5CQi2Y0n5QwFCuDOEFAmsz9JEbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25z
Lm9wZW5wZ3AuZmlmdGhob3JzZW1hbi5uZXRERTg2Q0QzNUQzRDBGNTVFNDI0MjJE
OThEMjdFNTBDMDUwQUUwQ0UxGBxydWJlbi53YXV0ZXJzQGxpbnV4LmRldgAKCRDS
flDAUK4M4dDdD/9ty9E09gpB9+Kwwk1YTcEzV/KiVZDOOCE8n4VpeCID9G2lTKw9
iWL9HPy5fEnXWEsn0YjOUlTh90+1n14Cqm0AWZsgucNPyfl7JRuN2Dqw86H7ttrm
xuabg175mec7BkXyYJtV3eoGgCF+UdGF1A1fXYYZsWrKUkX2xQMbPv0NJD/13v7U
idmTbAO8BrsgdP4qLkINPEgFy6F9HYL3Nc5tW9s/DomU48BZCVVIoO7ilmwKrouQ
93SaPxVTTIcgNpqNOGV97PO/cmmwySTnyKzgu92WlaA+kX2Oou3RSqLaEFv8PPIH
PFf0EyagbLTcvmgEEaINF4fH4uH/WSiuO8TXGIG7YpEjnafUNMJK9nCn/Zbf3nYj
4icZ6yp6fjy0zw/t2BlxiF60mX6zudi92x2tBU8xY4UtcQQIQceiAoHT8hWaO1f0
hF1JXBOiYDQOr42kLrQ+HxhUBAy5I07lDN+TwHXtS2hQXNYWRjfSXwhnHfI8C/vo
HeDLgKVe9n2d7YK0prWBkz4zX4tZZaulmxuHdveWfnEXaPB0M4ztqyzpBMUGE+9z
Ae7YdFgD6+CY5v1o/67yCPsWfJB4u8gzO+N6dKLfI2Pjx8J48STIOyHU/1cIN7Bm
j6SJkPXb0AWO9OYmZfGDUqV+v7EvZ+jBdTzF6TAXIPE2sX759Mavsto4tg==
=RdoR
-----END PGP SIGNATURE-----

--=-UyjpqpzkUeiIx/ra4ubG--
