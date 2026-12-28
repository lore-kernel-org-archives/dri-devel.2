Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D26606A687
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmx.net header.i=hgruber@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=BqA8yMSa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBE3410F4BE;
	Tue, 29 Dec 2026 10:22:13 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58FBB10E339
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:36:04 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798461362; mf=PGhncnViZXJAZ214Lm5ldD4=;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.net;
 s=s31663417:rsa-sha256:V4xMYqX1sEYqComhTJnPjWXZNRBe
 bv/FGHLAbW27VU2EhmBUFCEXU9PxxOu8TQ8S4ZHRCfD37DzKuPT7+xkmB73nGUWNhW4kJ6lXg80
 ObD0mYSgybvFWv/E0531At6cd4nbQ0l8De38XINh7+M/Z05BQT9O1ZAiJUyfs/CXWlrw36JMfXX
 Fir4iibUnGmo1UKCOwgHXAt0Ss9+/UpYohBVQInLs2Dy+jLk0P9DKlDvaq0KAfjuRZo1rfED4DY
 w1zjSpXQEctMEDt5mZxGYGfitzfdF+fzjZfYN0Rc/i2paxGpfj2CcEYTVJf4K8GPgiqGyFOI33K
 3WNgHTpdcccZHA==;
Message-Instance: m=1; h=sha256: /9c0vVHCM2YpkHMFHDOyK6FN9WQmlhNBD0MW1YN6Tvo=:
 j16hlz6+rJBcbgNP5IdMWcG00ggxkIn+jKXOu2TwLk0=, sha512:
 hRw2aVoe78Nyj0o5spGH/BMgw2M/vqHmFetHOPDMpj54JQMjH8tsI6MsdKEvqQTLAmZ+3UZGc3y5cQnLw3v3Mw==:
 zOxAaOVtbtGghQbXDaowaF6KExWXq2Hh53e85t6Ph+k8m1ybeoagJmvsPgRyV07vddmKmHIs7sVx7sciYhoQ3Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1798461357; x=1799066157; i=hgruber@gmx.net;
 bh=j16hlz6+rJBcbgNP5IdMWcG00ggxkIn+jKXOu2TwLk0=;
 h=X-UI-Sender-Class:From:To:Subject:Cc:Date:Message-Id:Reply-To:
 MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=BqA8yMSaMYaWLa5+Z+cbXEaVNMZkctPw5x790RbMxIfv0HMd+M/1ZR4eP+Cboz28
 Tmi6yctnRfXEqCTePAY1qyE/oy166p/hxP8vJMCqEmkadMFPYKvaRWau0qQzfPOp8
 MhD7/4SQAj7VW7ngvMAFZKwcLcDkRqcE2GqS2Ic+tV27uVJMbbcxZpWYhYaZKgdrt
 nf0wLsm4Bsq67wGxqTI+vJNxE3kasrMPX4S3ksUQEgHQzXJVWzzajW0OF93g28X6U
 +Tja+DAkKRxd2F2Fxq75/TD1GzV6z4rdQkkog2HZnRqH8SR2czaE88KeEXHLVS8W8
 QhhCIy/EOqEMxx+nqw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MnakX-1yA6Ar1CIX-00kU0V; Mon, 28
 Dec 2026 13:35:56 +0100
From: "Helmut Gruber" <hgruber@gmx.net>
To: ruben.wauters@linux.dev
Subject: GUD: introduction and an idea for used Android smart devices
Cc: dri-devel@lists.freedesktop.org
Date: Mon, 28 Dec 2026 12:35:55 +0000
Message-Id: <ema6cf7e89-a497-4f4c-9742-c2558f2237fc@gmx.net>
User-Agent: eMClient/10.4.0.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Nn0F/jHcQ4p4qodbxC8QYoKydCsr1UbQAfC+cLfiHlBe15IwoEm
 2drIHBeICAKfuXC5ChfdpQJWRcnRWjGnF8bWM7N4b6tB4aZGszDzTvq58pL8A+lUHj59wDT
 iOd5/0etEXZ4la371Dqgr84BI5eYvJ4xOwjAKJ6RazFGHTkuxYIBx9y9XFkzmhJUs6sKhSi
 Cc4ruWDxXBZ2/7656R7jw==
UI-OutboundReport: notjunk:1;M01:P0:xSGFcUGuERE=;d8Fn6gt1+wE3JwAsmhy/pU3o+WD
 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
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
Reply-To: Helmut Gruber <hgruber@gmx.net>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ruben,
my name is Helmut, I'm a software developer from Germany, and I have=20
become quite a fan of GUD. Thank you for keeping the driver alive.
It started with GUD firmware for the Thumby, a keychain-sized game=20
console with an RP2040 and a 72x40 OLED:
https://github.com/1linux/thumby-usb-display

Plugging it into Ubuntu and simply getting another (very tiny) screen=20
was great to see. A GUD driver for Windows followed. It behaves like the=20
Linux driver, so the same device works on both systems.

To be open about it: the code for both was written by Claude AI. The=20
ideas, the direction and the testing on real hardware are mine.
I would like to stay involved and help where I can, for example with=20
testing.

I also have an idea I would like your opinion on. Many used Android=20
tablets get thrown away although their screens are still perfectly good.=20
I would like to give them a second life as a fast second screen for=20
Linux or Windows: plug in the USB cable, start an app, have a second=20
display :-)

It would probably need some changes to the Linux driver, so I would=20
rather ask you early than turn up with a big patch series. I would also=20
like to know how you feel about AI-assisted patches for GUD.

Does that sound interesting to you? If so, I'm happy to send more=20
details.

Best regards,
Helmut Gruber
