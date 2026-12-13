Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C104C606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=L1EeZ2fS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B7BA10E32B;
	Sun, 13 Dec 2026 21:38:38 +0000 (UTC)
Received: from mailout-l3b-97.contactoffice.com
 (mailout-l3b-97.contactoffice.com [212.3.242.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D52910E32B
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:38:32 +0000 (UTC)
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
 by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id A44FC247F;
 Sun, 13 Dec 2026 22:38:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1797197908; 
 s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com; 
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
 bh=KK4wXg6vD+f0LBgs7AA8d8eDPdhfd3ad8jd0G65YkuY=;
 b=L1EeZ2fSjMK7sC31gYoowEDy7OsXnRL1NfrAqZ/YVOQXcfJDEUUx+zAKNLhV8g0H
 Ex7q24qBFXT2OJD+TPmQgAEaz7v2Zp+QvJN/WtUKEoh9hJcAG7YL0J69CkBbzV+z0S2
 mA3L5kMsr9cSRSCCXyVMMDjgMGnvkRFjlAk6rxdufB0F6ydyaBJcDt7zRiD+PvVdG5s
 EGi2GdpP4ig5iMn37Lak6sMjMTIBWfh4M/dlcw5AbwPobsZlUZWytSKLZVGMFctgd1H
 KBclGiqfJYU0Vz8Ox6PJBskZN7ttm+PcyOtpE6SGm4WBRA1dTDLTviGIjawGYZtyieq
 0wnL9wK5cg==
Received: by smtp.mailfence.com with ESMTPSA ;
 Sun, 13 Dec 2026 22:38:27 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Maarten Lankhorst <dev@lankhorst.se>
Cc: Maxime Ripard <mripard@kernel.org>, Natalie Vock <nat@pixelcluster.dev>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 cgroups@vger.kernel.org
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by
 another task be charged to?
Date: Sun, 13 Dec 2026 22:38:28 +0100 (CET)
Message-ID: <20261213213743.130002-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <1c4fa20d-183d-47d8-bb0d-3448ad800356@lankhorst.se>
References: <20261209034500.665907-1-brianwitte@mailfence.com>
 <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se>
 <20261209212725.81184-1-brianwitte@mailfence.com>
 <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
 <20261210220434.10197-1-brianwitte@mailfence.com>
 <1c4fa20d-183d-47d8-bb0d-3448ad800356@lankhorst.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: kPnAQ8zqY62QyT9+kPV8BSllpyR1uvPvpHNKoD9rBUI=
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

Hi Maarten,

On 12/12/26 22:43, Maarten Lankhorst wrote:
> I think it can be adapted for implicit pinning as well by adding that as a separate
> case with dmemcg_charge_pin that goes over limit, and adding a separate max_pin [...]

Then I'll base the series on your patch rather than add a scanout flag
of my own. One caveat: the -ENOMEM I reported is the charge for the
contiguous copy, in ttm_bo_validate before the pin is taken, so that
charge has to go past dmem.max too, not only the pin charge.

The evicted row in my table is the same case: the display pin moves
the buffer back from GTT. Move-backs with no pin (KFD's restore worker,
CS) stay in the creator-charging series.

Brian
