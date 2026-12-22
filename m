Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC035606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=UUfTwOi8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=f0LzPzEA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 415EC10E092;
	Tue, 22 Dec 2026 22:27:31 +0000 (UTC)
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A59E010E092
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:27:20 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=UUfTwOi8ufL9133OxrcVrCkK1b34wZgvY32SAAZaEdXuid8FRDP2nS9lZ4Sptj+UEHnTiiVBBk0dPSAibKZxT9x7b54nn88CLMT/189XFbILEE8fNoqTtCG4X6wfaAZG9Cy3a5SS4zw6zFdRGAtFzQz7/k2Pk7xVvu46XyeFyC8Tx4NpJf6KKIEhMX+UI9D0/UhkynLgquv24J0A5d9szqCxMnjOYY9rDcPM6Kostk4c+486Mzdix2rhpzjOr6/lHSh3hpjW2C29pUv2m/l1eAM2r6GSQU/112ajEV503ILvf3+rIxkJL8YfARQVonNo9O9yymb54R1Awf8FfvHpDg==;
 s=purelymail3; d=kmn.io; v=1; bh=+MT7b/Bb/91GUg6pspxvXUo+uVD7ZRR8+yiG32cAzjI=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=f0LzPzEAf5NCvlRN8imMDqPcgjrIj9RuqtXtn1NUonE81L2U7lh+GAXQ3VYCv9pY7Oy0UMAaRFoaIGgtxZQpUFLJMUQcXH/32FcjA2YTAnZCCqt57JdTqIVrw8J8YKKbEhMq/19T+lkPuxngnviwpiDlYKnfirctpuwAq3MEQStKr311VUr3Te4tbbVxpcpLIclvd/TIxLdsj1ebLMwGS7bdMWcuZHxkm0Kyqe+S+rvyM+4EGRAcPPYoe2uJoEP4wsTGpc3o9iq1tjMmQio5zE8lA3URCXI2Tpu7Ti9/0wQW7ennxDcW9ZpfqBedJFCGKX5Fa0E7qTtGMr4Ge8TfCw==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=+MT7b/Bb/91GUg6pspxvXUo+uVD7ZRR8+yiG32cAzjI=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1570872712; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 22:27:15 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] drm/gma500: destroy the Poulsbo LVDS backlight I2C
 bus on unload
Date: Wed, 23 Dec 2026 07:27:05 +0900
Message-ID: <20261222222705.3328560-1-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-285057@kernel.org>
References: <20261222212018.3011767-1-alex@kmn.io>
 <20261222212018.3011767-7-alex@kmn.io> <sashiko-outbox-285057@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, sashiko-bot@kernel.org wrote:
> Destroying dev_priv->lvds_i2c_bus in psb_driver_unload() before
> iounmap(dev_priv->vdc_reg) would tear down the adapter while MMIO is stil=
l
> mapped.

Yes, the order is not good. The patch does not make it worse, without it
the adapter is never deleted at all, but it can be deleted earlier.

psb_driver_unload() is shared with Cedarview, where the LVDS connector
already frees the same bus. So for v2 I will move it to
psb_chip_teardown(), which is only used on Poulsbo and runs before the
registers are unmapped.

The DDC buses are also destroyed with their connectors, after the
unmap. That is older than this series and I would leave it for a
separate patch.

Patrik, I will wait for your comments before I send v2.

Thanks,
Alexander
