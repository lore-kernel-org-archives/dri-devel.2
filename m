Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1354A606A329
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NrKAxmSG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C7D810EE26;
	Mon, 30 Nov 2026 10:15:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0FE910E566;
 Mon, 30 Nov 2026 10:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796033703; x=1827569703;
 h=mime-version:content-transfer-encoding:in-reply-to:
 references:subject:from:cc:to:date:message-id;
 bh=ev9okGsh1LjCTyuaP5iTxh3tppVp1moV7QelQehM/RM=;
 b=NrKAxmSG6esmYwwqwgwM9GHlHvW6vxLBXPscngNGvhxKvTLwydWNy2YR
 WUD0PLhetHv1aQJcI1byWgLYKzJsc88/6gnabPEC172n6q/wW/AwpSHyA
 vGWGriqoawjAuVN64XeFUxOuv9Zsv/I99C11UW1nirpGy7LzQNb/OEcLT
 hv2ld84sMFVG9xMpd4idZ8YWkkd87bOFnUAKeea1PclwVZeK0VHIe/zlc
 xeEwrRwt0v5jFARpG/aRmF7ifThI1a65ft2w3FJbPJn/7HGRUP+ENDu80
 1HNbGeUC3fDmIWgPuo17kv3NMYBqbv3foEBHTLpgVh9+FlJKNd3QIR+Ff w==;
X-CSE-ConnectionGUID: d4VVuOfgSzW2G2lpfHJTSw==
X-CSE-MsgGUID: fYelN8tdSle2TgIiwRuTvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4773700"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4773700"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:15:03 -0800
X-CSE-ConnectionGUID: 5TLt7oEzTGWxra5kUgWbpw==
X-CSE-MsgGUID: KHm73QAfRdyu9AS7pDbHow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13027383"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:14:57 -0800
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <179490363459.14567.17741084775869143840@jlahtine-mobl>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-15-mika.kuoppala@linux.intel.com>
 <e97d0efc-a6de-4060-be48-c2ca128461b1@amd.com>
 <179490363459.14567.17741084775869143840@jlahtine-mobl>
Subject: Re: [PATCH 14/20] drm/xe/eudebug: Add userptr vm pread/pwrite
From: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: simona.vetter@ffwll.ch, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com, gustavo.sousa@intel.com,
 jan.maslak@intel.com, dominik.karol.piatkowski@intel.com,
 rodrigo.vivi@intel.com, andrzej.hajda@intel.com, matthew.auld@intel.com,
 maciej.patelczyk@intel.com, gwan-gyeong.mun@intel.com,
 dri-devel@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>,
 Mika Kuoppala <mika.kuoppala@linux.intel.com>, intel-xe@lists.freedesktop.org
To: Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>
Date: Mon, 30 Nov 2026 12:14:55 +0200
Message-ID: <179603369522.311592.8848873277273979013@jlahtine-mobl>
User-Agent: alot/0.13.dev2+g40c57d620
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping, Christian.

Would be great if we could reach a consensus here before the
holidays kick in.

Regards, Joonas
