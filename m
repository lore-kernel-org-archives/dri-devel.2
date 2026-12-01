Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A876C606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=aypKG7Qg;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=EMBLVRMg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C451810FFE3;
	Wed,  2 Dec 2026 09:30:48 +0000 (UTC)
X-Greylist: delayed 338 seconds by postgrey-1.36 at gabe;
 Tue, 01 Dec 2026 21:58:39 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0730610E9F4
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 21:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=fe-54a0ea1b23; t=1796162318;
 bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
 b=aypKG7Qg2wX87ifDkF3sE5QmWpLYmXdjdaGpKgrBdpkytuxy7gCPmsKSCk5Epovt3T81RxhGT
 wpxnh16MNTaLhzVk45dbUgBO1DYV+PVIFMvvstfaC3XJaD1xruGBJPXYgFLTdJchfuKGBn3ihgW
 g71s8NattAjHUMXB5entOxc=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: References: In-Reply-To:
 Message-ID: Date: Subject: Cc: To: From: CFBL-Address: CFBL-Feedback-ID;
 q=dns/txt; s=default; t=1796162318;
 bh=l0nyL4eTxUEHX1nhXbFQ6muOgvCcZAFr2KK3iKjtDU0=;
 b=EMBLVRMgVLAf27qYvtmfYZAJSnVN/Et9yoEKj+r9ah3EdI5xP4qy9bp2nK5nP8F3cXKIJpWtH
 lQRgADif0263NkfIgsEt1qiPKKF+fUbuB3uGrGs18aVvDIZQFgTjejLuHDOOk4G74LgPPG2Osfs
 rYP6Fl8NpQW9IjtPOiCJpEQ=
CFBL-Feedback-ID: 6b0f4184cd02cb9900ce9f92:8666a0e1fe3efc14276f31be547aa16e
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0f4184cd02cb9900ce9f92
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.42
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: nouveau@lists.freedesktop.org, "Eugen Hristev" <ehristev@kernel.org>,
 =?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
 "Jakub Kicinski" <kuba@kernel.org>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alice Mikityanska" <alice.kernel@fastmail.im>,
 "Jeff Johnson" <jeff.johnson@oss.qualcomm.com>,
 "Lyude Paul" <lyude.paul@maintainer.cc>, "Chuck Lever" <cel@kernel.org>,
 "Michael Grzeschik" <mgr@kernel.org>,
 "Alexander Sverdlin" <alex@sverdlin.org>
Subject: [PATCH 2/2] .mailmap: Add aliases for my many identities over the ages
Date: Tue,  1 Dec 2026 16:51:40 -0500
Message-ID: <20261201215148.535215-2-lyude.paul@maintainer.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201215148.535215-1-lyude.paul@maintainer.cc>
References: <20261201215148.535215-1-lyude.paul@maintainer.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Somehow in over a decade of working on the kernel, I never noticed there
was such thing as a .mailmap file! Since this got pointed out to me after
updating my name in the MAINTAINERS file, let's update .mailmap with all of
the aliases/deadnames I've used over the ages.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 .mailmap | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.mailmap b/.mailmap
index 32fd712cc8997..8a100814f598f 100644
--- a/.mailmap
+++ b/.mailmap
@@ -591,6 +591,12 @@ Lucas De Marchi <demarchi@kernel.org> <lucas.demarchi@intel.com>
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude Paul <thatslyude@gmail.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <thatslyude@gmail.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
-- 
2.56.1

