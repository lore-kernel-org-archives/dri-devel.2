Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB629606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=okHOdc2b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 537EC10EB21;
	Sat, 19 Dec 2026 15:15:36 +0000 (UTC)
Received: from mail-106109.protonmail.ch (mail-106109.protonmail.ch
 [79.135.106.109])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0938E10EB21;
 Sat, 19 Dec 2026 15:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1797693324; x=1797952524;
 bh=Gmgx+XR321lcemYtCGF8gCUwZCKIpoJIazs/Wb3jFy4=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=okHOdc2bFG1wsQJLUeWR28y4t0YPZ9p9PgnJz+Q693jpIVDxzNq9r3Ujp6dDYokPG
 OguKg742gEdyQSwW1evPq+mO4a0GDkUpsM09FsUMgARiV6mT/+XD7wQpI0CMvuGluX
 EUd0Gg1XWfsKoTMsnrT0TKwtiOE1cX0rL7qoGn12Gx4zrGVWeeVLuFpSaj955zi4od
 k2u3g04n36lljUvzrKidIVxwPKKYtQ1guvRC0Ac5/BTmvn4c8ojzU2p7E0SY3ozFkC
 QnjTAPqjyGuBUlX4J86FKCBTUXzUgh+7BDKgllfzhLse1DIsN1+lfuKn6SqWg5fFr+
 Cl1RLx5Cr80pw==
X-Pm-Submission-Id: 4js7PP0VGMz2SchD
From: "Beat M. Liechti" <beat@softbase.tech>
To: Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: dmitry.baryshkov@oss.qualcomm.com, robin.clark@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH v3 0/2] drm/msm: fix CTL/LM swap on color management
 changes
Date: Sat, 19 Dec 2026 16:15:20 +0100
Message-ID: <20261219151520.13364-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAOE8VumgR-7WaFxHutRsLMnrHkKZKJQYLHw94CNzZkhiKssLQA@mail.gmail.com>
References: <20261211065643.14520-1-beat@softbase.tech>
 <20261211070234.15862-1-beat@softbase.tech>
 <CAOE8VumgR-7WaFxHutRsLMnrHkKZKJQYLHw94CNzZkhiKssLQA@mail.gmail.com>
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

thank you for the thorough retest, and for the correction about the
TEST_ONLY commits.

That rejection is expected: without a LUT or CTM the CRTC has no DSPPs
reserved, and reserving them needs a modeset. Falling back to applying
the color in the compositor is the right reaction. I mention this in the
cover letter of v4, which I have just sent:
https://lore.kernel.org/r/20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech

v4 clears stale mixer state on resource assignment and checks for
reserved DSPPs instead of the old CTM/GAMMA_LUT values, so setting a LUT
again after clearing it needs no modeset. As that check changed, I
carried your Tested-by only on the msm_atomic_check() patch. Another
test on v4 would be much appreciated, if you have the time.

Kind regards,
Beat
