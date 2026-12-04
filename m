Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA93D606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nNdpipdw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4513910E156;
	Fri,  4 Dec 2026 02:37:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AE3510E7BB
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 02:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796351821; x=1827887821;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yo5AZBGLWF/aPW1W4XP8519dER+aMDEJ0vL+C7HyDWU=;
 b=nNdpipdwTrY6QTzvBgXwBhGB4qOJy/+s0BrR5d4PxUsAjk4q05svX0K7
 Z/+FpE1jBK5PRE+rjmOI/vcQkbosdUS1QaQnAdHlh0X8XvMCaeXozkURK
 D+VHDiJZqSXX52jvTLE9WaORGgT2++4bGaOFkmtqyqfdh37ls2zk0OB3Q
 kqku7R0EApUV7wxQ9alHVFUHz3lvz11Z+6CnA73pF/YDIHDD0dhlccp4Z
 bhAIJNkiZfB15415Ln0k/Q0kSRiheL2qPLCjpttZ3arQN/TK0aGG/zYPg
 DVNLq8VS4al6GiOEq2SUlbbzMpmwz7lIrqfK4Aq2Q37EJLKcmYoniKDoj w==;
X-CSE-ConnectionGUID: AOcHsYsST2at9jq94DXpEQ==
X-CSE-MsgGUID: JPvt9208QH+38F46b52B9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5338668"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5338668"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 18:37:00 -0800
X-CSE-ConnectionGUID: AuNLj15ASbaX9TUAKm3x7w==
X-CSE-MsgGUID: f+WneaU0RUO49cWK0nLxXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14089988"
Received: from xiaolu.sh.intel.com ([10.239.146.103])
 by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 18:36:58 -0800
From: Eriksen Xie <xiaolu.xie@intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: dri-devel@lists.freedesktop.org,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Eriksen Xie <xiaolu.xie@intel.com>
Subject: Re: [PATCH] drm/edid: Don't prefer reduced blanking for standard
 timings on EDID < 1.4
Date: Fri,  4 Dec 2026 10:34:58 +0800
Message-ID: <20261204023458.3972217-1-xiaolu.xie@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <59a45731615cc6b5b521625f88fed44d6c4758e7@intel.com>
References: <59a45731615cc6b5b521625f88fed44d6c4758e7@intel.com>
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026, Jani Nikula <jani.nikula@intel.com> wrote:
> Please share the EDID. We might as well add the EDID in the commit
> message.

Sure. This is the EDID of the DELL P2715Q (EDID 1.3, standard timings
include DMT 0x45 1920x1200@60, GTF range limits 29-75 Hz V, 31-140 kHz H,
max dotclock 600 MHz, no reduced blanking flag):

    00 ff ff ff ff ff ff 00 10 ac ce 40 4c 35 33 32
    1d 1b 01 03 80 3c 22 78 ea ee 95 a3 54 4c 99 26
    0f 50 54 a5 4b 00 d1 00 d1 c0 b3 00 a9 40 81 80
    81 00 71 4f 01 01 b8 ce 00 50 f0 70 5a 80 18 10
    8a 00 55 50 21 00 00 1e 00 00 00 ff 00 34 30 46
    48 46 37 37 48 32 33 35 4c 0a 00 00 00 fc 00 44
    45 4c 4c 20 50 32 37 31 35 51 0a 20 00 00 00 fd
    00 1d 4b 1f 8c 3c 00 0a 20 20 20 20 20 20 01 ff
    02 03 3b f1 55 61 60 5f 5e 5d 10 1f 20 05 14 04
    13 12 11 03 02 16 15 07 06 01 23 09 1f 07 83 01
    00 00 6d 03 0c 00 10 00 00 3c 20 00 60 03 02 01
    67 d8 5d c4 01 78 c8 00 e2 0f 03 08 e8 00 30 f2
    70 5a 80 b0 58 8a 00 55 50 21 00 00 1e 04 74 00
    30 f2 70 5a 80 b0 58 8a 00 55 50 21 00 00 1e 02
    3a 80 18 71 38 2d 40 58 2c 45 00 55 50 21 00 00
    1e 00 00 00 00 00 00 00 00 00 00 00 00 00 00 43

Feel free to add it to the commit message when applying.

BR,
Eriksen
