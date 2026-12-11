Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63EB606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=Z2KGqwnj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37ACA10E1AB;
	Fri, 11 Dec 2026 07:03:09 +0000 (UTC)
X-Greylist: delayed 367 seconds by postgrey-1.36 at gabe;
 Fri, 11 Dec 2026 07:03:02 UTC
Received: from mail-07.mail-europe.com (mail-07.mail-europe.com
 [37.187.220.204])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 327A110E1AB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1796972568; x=1797231768;
 bh=t0wTNoC9hfWSGX2LI4HI7BimQO0y4gHy/2Oz6YYogkA=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=Z2KGqwnjpAtjeOT3jI/uV6rP70iWOrunw2qL8bxB2Xgo96hFjuLP6hgKCVNDajxAY
 Emt594jXd79lnv+fMC7Mpw35x3w3zWejYRu/IFq28Z2m0QpQNzgvRFTTFeAQb+bzS6
 yowSC8Px7Ayab4uP+TmxaNGWd4BYTUSg6PiaxL0h3f8fmdUs+nXsodHXFjvt0umDwp
 fW66AaQJnVBDTAuoVVUvZ0k0tA5cMhnAJloNhZXlHCZhm9L7iNIuhE2JFZm4af4kI2
 3CbXPTBh+AlEfH6fmQulD8NsQwLbq87Hoo+u+z8YWugM8mrP7ZFyOrKWN6Mx1bvytd
 lQWN4s+SGaNhw==
X-Pm-Submission-Id: 4jm0rZ05GYz2SchG
From: "Beat M. Liechti" <beat@softbase.tech>
To: Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management
 changes
Date: Fri, 11 Dec 2026 08:02:34 +0100
Message-ID: <20261211070234.15862-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zhongyuan,

thank you for testing v2, and for confirming the bug on SM8550 with
KWin.

Patch 2 is unchanged apart from its commit message, so I carried over
your Tested-by there. Patch 1 changed: following Dmitry's review, a
modeset is now only required when CTM or GAMMA_LUT gets enabled on a
CRTC that had neither, no longer when they are disabled. I therefore
dropped your Tested-by from patch 1.

As you offered, could you repeat your tests on this v3, especially the
first login after boot and Night Light off/on? If all is well, please
reply to this cover letter with your Tested-by.

Thanks,
Beat
