Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A4B606A33A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=mFbS1Q1z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=NABlbKi8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F350510F07F;
	Wed, 23 Dec 2026 08:45:29 +0000 (UTC)
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DF4110F846
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 21:32:37 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=mFbS1Q1z8dlX1GVBAGxbKdg33kCUuS9h5TPZ8/8TOk9vywrcWsAkybGdnmUw8bv+UKxumJM2m4nqloVEntdQx+iFTa51985flJsj6IeiRRzJvPuaPBrGn66zG9ag7/MBR8qbiwYEeEpR26m4EuHX4H420nG9mZ9Cyaq0RIUQ1tEvPju45HcxroqB0qKjS2jms7gsj6JIatGM9sISiE7rcG3doXCSfHF3ZhNJBpRSHJSPsXdwgib7PlLRcN1OcOJ+NDrGA2bnD5TTgKJUMo65HOk++ClyXFZ6lIawlqaSdAaHLBjxAg2XhFFx3w1w2c3ZshbexXmTsAichoO1kN0EJA==;
 s=purelymail3; d=kmn.io; v=1; bh=8WKdBVD14kxrMcSbYM0Ym3RrUjQo3VlZrzaZxsHm/wY=;
 h=Received:From:To:Subject:Date:Message-ID; 
DKIM-Signature: a=rsa-sha256;
 b=NABlbKi8BqC8VfdwzxvhyuXf/gavcqIVd23eHuH8+4cZDRHJyDQSVifjh1SqwXszytZ2eUuDhcrCfQ/b6Z0GSJfDc/GQ4kVFcd7B7D78nWR+3qlwV5rkcY12SZRk2OByiRX1DjSJH2iqVdjqyrymYCmsAPKFASHG/JUBH5NsFiZ9xPvKfiDhf98RjuctPyQYah9/9ZCFWCPTn1Igf3+d+4WizuW+Sw47zgLJnQWxnC8utza1i0RTHo+bnKDqTVSAuV79TBXfWprcESlOqMUm5B6gkcK8Wsn9j9sVNHA5aHop/E7ZSZkTIkTxZXUfOhSLuzqV9tsHom7YB32DBkcKFg==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=8WKdBVD14kxrMcSbYM0Ym3RrUjQo3VlZrzaZxsHm/wY=;
 h=Feedback-ID:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: dri-devel@lists.freedesktop.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 914503041; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 22 Dec 2026 21:21:06 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
 dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/gma500: fix suspend to RAM on Oak Trail
Date: Wed, 23 Dec 2026 06:20:58 +0900
Message-ID: <20261222212100.3012608-1-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

A Fujitsu STYLISTIC Q550 (Oak Trail) does not come back from suspend
to RAM with gma500 loaded. The driver switches the display power island
through I/O ports relative to a base that is only set on Cedarview. On
Oak Trail it is 0, so suspend writes to the interrupt controller and
then waits forever on an unrelated port.

Patch 1 reads the base from the hardware. Patch 2 puts a limit on the
remaining endless waits in the same suspend and resume code.

Suspend to RAM on the Q550, with an RTC wakeup:

                               resumed
  without the fix              0 of 2
  patch 1                      2 of 2
  patches 1 and 2              6 of 6, three of them with X running

No wait timed out with the patches, and a test picture on the console
was clean after the resume. Patch 2 changes nothing visible there, it
only removes the ways to hang.

The runs with the patches were on drm-misc-next 9ca8ec2d6579 with a
32-bit x86 kernel and with the gma500 unload fixes applied, which I sent
separately. The two series do not depend on each other. One of the two
runs without the fix was the unmodified driver on the same tree, the
other an older drm-misc-next with other gma500 patches; the suspend code
is the same in both.

The board also logs "NMI: IOCK error" on each resume. It does so without
gma500 as well.

Not tested: HDMI output after a resume, hibernation, and any other Oak
Trail machine. Poulsbo and Cedarview do not run this code.

I used Claude Code (Anthropic) to find these problems, write the patches
and all the texts, and script and run the tests. The machines are
mine: I set them up, handled them during the runs and checked the
screens. I reviewed the patches and take responsibility for them.

Alexander Kamanin (2):
  drm/gma500: read the display power island port on Oak Trail
  drm/gma500: bound the Oak Trail suspend and resume waits

 drivers/gpu/drm/gma500/oaktrail_device.c | 107 +++++++++++++++--------
 1 file changed, 71 insertions(+), 36 deletions(-)


base-commit: 9ca8ec2d657977718af097b914509fa4fe7e482a
--=20
2.56.1

