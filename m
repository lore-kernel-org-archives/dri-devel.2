Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54823606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=d2H+xT35;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=a8nwWCwo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBC3D10E5C8;
	Tue, 22 Dec 2026 22:04:31 +0000 (UTC)
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A05110E5C8
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:04:20 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=d2H+xT35/ohV24AeGVqMPxDp6mthYwWg3Ff3lba4v+KLwyz4dnZ6BPwnGM+AMFZIP/qcs4gdl3UOZ7W8erqG7Fsq4DtzSLeMr+z7sCJ5tq2W2AY5+pu3jRCnjYzdStQZZBBb55YI5I4gFdQIlZ3C3OhcqnT+EWXK1aEXkzJY9QryQhcesgfuhajS1yAJ0ysLjNpV63j90RW0f+hxvEkP5S5j+mgoDbnOMoaVzTRv04tmtffW7e4CUxltPjqMtDuH1Zaeo+1O7LbijbX+mjbFzSQDObfrMSqBb6Z7XABUumfdQKV7YzuV7l5NX4ST6y5uRGYhM0pa7qwHGg5jTdp7jw==;
 s=purelymail3; d=kmn.io; v=1; bh=qnySGhZb55RnqDBSAdGI8R9B0tt0P5rrRjww3kQm0qk=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=a8nwWCwoWOZ6J18mbXooxWLIdy24x/2W8PeY5DPpNFTsJYVQhYwxT51sU4KaxQDZO2pn8LtJCSifvd+1/ArBBA0kdna8x6dAT9Rk0cmkp/dYzeB113zy13xiz1FOTJ21BCNON8tsfCeYslWVlsLAFBLSShjXT+i80CPxbTGNDT+K+ArhlI2p9wp3Ao7BnxiumKPMVuJ32/fvCFHtKTonG0JpgF/oPlRlCnRih8p/+rs893qGAiWHcsESF3gjvnMotluXN2WDOaC/5ds1Q/42i6h+5bcIcSmw8YcGW+UN9iimQS+pYucVDdbomGx1m7dNHOfV89CRQ96ZL3zRff2g9g==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=qnySGhZb55RnqDBSAdGI8R9B0tt0P5rrRjww3kQm0qk=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -886244206; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 22:04:17 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/gma500: read the display power island port on Oak
 Trail
Date: Wed, 23 Dec 2026 07:04:05 +0900
Message-ID: <20261222220405.3255201-1-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-285046@kernel.org>
References: <20261222212100.3012608-1-alex@kmn.io>
 <20261222212100.3012608-2-alex@kmn.io> <sashiko-outbox-285046@kernel.org>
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
> oaktrail_power_up() already does a read-modify-write on PSB_PM_SSC;
> oaktrail_power_down() should likewise read PSB_PM_SSC with inl(), set
> pwr_mask, and write the updated value back.

This answers the same comment on patch 2/2 as well.

The full write is not new, these patches keep it. The original staging
driver from 2011 already wrote PSB_PM_SSC this way for the display
island. On the Fujitsu STYLISTIC Q550 the register reads 0 while the
display is on, so the value written is the same either way and no other
island is changed there.

Still, a read-modify-write is safer and matches oaktrail_power_up().
Patrik, if you prefer it, I can add that in a v2 after testing it on the
Q550.

Thanks,
Alexander
