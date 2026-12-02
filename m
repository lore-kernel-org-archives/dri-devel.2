Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BD8606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=NB0fQ6W+;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=UjdCkXzq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A9E710FFD0;
	Wed,  2 Dec 2026 09:30:27 +0000 (UTC)
X-Greylist: delayed 316 seconds by postgrey-1.36 at gabe;
 Wed, 02 Dec 2026 00:50:41 UTC
Received: from a27-38.smtp-out.us-west-2.amazonses.com
 (a27-38.smtp-out.us-west-2.amazonses.com [54.240.27.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BF7810FE21;
 Wed,  2 Dec 2026 00:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1796172324;
 h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:Content-Type:Content-Transfer-Encoding;
 bh=av6EGbRYbHB/eMYSasqv1s3/YVXH4QJJdA00ulVWBDU=;
 b=NB0fQ6W+G8kyhtGu9HQ1hBBJP4c1efFy+RVWPsT/x6B7gPcIQCx/nD+vN0KYZAMc
 sNCXMafFm35OkXGAq6jlEaiof9fQGskVFMhuymw2yUCG6h/XqjlzRPhIDmoi69z4uO8
 rr+66xzMobPfZloCJd7r63yPBktm4KiRNlDJK5yY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796172324;
 h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:Content-Type:Content-Transfer-Encoding:Feedback-ID;
 bh=av6EGbRYbHB/eMYSasqv1s3/YVXH4QJJdA00ulVWBDU=;
 b=UjdCkXzqXGAopZCc/qGjn4fkop376Jo4Vpq25Nro9pMNDGbokhf+LqOu9o/B9z3Q
 Qf0sAPED3F526lDgBYf3EB7AOR0LunUBC9LH/CzLnZUAExZ4wPE14awc8LDNUuFWf2i
 SjiHap7nqWB9bmijCcqDnbRUgGqKbTm87Dp6Wf/M=
X-Virus-Scanned: Debian amavis at 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 00:45:24 +0000
From: lewis@retsim.com
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: alessio.belle@imgtec.com, dri-devel@lists.freedesktop.org, 
 imagination@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 luigi.santivetti@imgtec.com
Subject: Re: [PATCH 0/2] drm/imagination: fix teardown use-after-free after
 removal
In-Reply-To: <961d2251-8fcb-4421-ba5a-214338d19bf8@gmail.com>
References: <010101a211d069dd-d7d74cfe-9be6-48c0-a9ac-df04d73fa3ed-000000@us-west-2.amazonses.com>
 <961d2251-8fcb-4421-ba5a-214338d19bf8@gmail.com>
User-Agent: Roundcube Webmail
Message-ID: <010101a234369f5d-57c4ed4a-dbbe-41c1-b2b3-cfd9812a0710-000000@us-west-2.amazonses.com>
X-Sender: lewis@retsim.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 8bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.38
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryan,

On 2026-12-01 04:06, Ryan Brue wrote:
> pvr_remove() still warns about objects that are alive at teardown
> (pvr_drv.c:1529, pvr_fw.c:1023, drm_mm_takedown(), pvr_context.c:549),
> as before. I don't think your series claims to change that.

Correct — those WARN_ONs are expected since outliving objects are
deliberately leaked rather than reworking device lifetime here.

Thanks for testing this on v7.4-rc4 with lockdep and the device-lost
path; I'll pick up your Tested-by if a v2 is needed, and I'm happy to
coordinate rebase order with your v4 however maintainers prefer.

Thanks,
Lewis
