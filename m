Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF66606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1UIxiwA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD3AA10E4D7;
	Sat,  2 Jan 2027 10:54:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68EBF10E4D7
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 10:54:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 25D31417FA;
 Sat,  2 Jan 2027 10:54:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E85111F000C4;
 Sat,  2 Jan 2027 10:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798887276;
 bh=NmGbK4e57oFVpXSECsFVESL97nZtVGuWVT80OUAK16M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=a1UIxiwAhttIm4vwrd7IYEWzN/K1KdPInVqgbf/zcr5jZBEEM9C7lkInPTUkZJDhN
 6k6HdJXI1MI0lMwUpr/L+y+C4HIq02v6JnmLPLtwG2UiR3SAq0VxM9ZGIc4f6MUX9q
 tZQ3LSztQLGx/zpurxlnJNg5THbykH4jzq4DxxXveEPzZVJTGJ27I+G4r4XPIIhwXD
 PFivfxnSbaiFUd1h/ySZ57Ep5E3rL3igdbH0zMbHiyDc1n9Jgoh+RCXV1N9dNnCeje
 3FS83gPYG/U31/47RPsLf5J7GVwHHE0yaqkvnzNZXJZ8TchmKMOwuvszuI/w7l5+7E
 mUNwvDrdPixTA==
Message-ID: <sashiko-outbox-295327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] staging: fbtft: fb_tinylcd: fix alignment in
 init_display()
To: "Aditya Dhruva Bhaskara" <adityadhruva2003@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101185705.34878-2-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
 <20270101185705.34878-2-adityadhruva2003@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:54:35 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] staging: fbtft: missing Signed-off-by trailer in commit message
--

commit 5af4dffda57922946f2bb7e02ffce1697803d7da
Author: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>

> staging: fbtft: fb_tinylcd: fix alignment in init_display()

[Severity: High]
This patch is missing a Signed-off-by trailer for Developer Certificate of
Origin certification, which is required before a patch can be accepted
(Documentation/process/submitting-patches.rst).  It needs:

  Signed-off-by: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101185705.3487=
8-2-adityadhruva2003@gmail.com?part=3D1
