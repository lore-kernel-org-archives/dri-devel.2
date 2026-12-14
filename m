Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17EF606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XjqSfgaQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0EC210EC52;
	Mon, 14 Dec 2026 23:13:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2642510E699;
 Mon, 14 Dec 2026 23:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797290024; x=1828826024;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=4yFt/Ygd6C7SwUdpIvG2aWQ92CewYbZt93Gg4PKU+aQ=;
 b=XjqSfgaQGQA2N6SOQfrFYj1ik3Jx8g0b/LRioPOtJs+pPBIwLFg1OrGI
 ImnPmUwdyZZyKVW+fPfAgEDHvz5vvon653FYlaMal5DFuc44ZNTSyB2gX
 TufvZUaj7K0qERzOiX9RoxxwtBRpn/B6Cz/7wklvxUhpDArbaEvI3DXNC
 Q5sapOdsTx4jwIwe5OGJmgcDVncUXrT+6ga8w4Dmv5cZ3n1Ag1xeszCct
 s9RaYqIOg6vOj+EvCaiRkvAy+EQzCMfdIqwfwZz9/BXez1RO9V4x7mHxL
 hzafzTHirj+h5V2yYoVlwdsumx7KWDiiexC2/nUIX1KQoOz3LISHo71NO A==;
X-CSE-ConnectionGUID: IHi0bBr0QzyccIeXdybR2g==
X-CSE-MsgGUID: rci9PqR8Qh2k7CCCIbfgrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6206348"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6206348"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:13:44 -0800
X-CSE-ConnectionGUID: BOMp0WV/Qv+sB7vQjips1w==
X-CSE-MsgGUID: JijAwPoIRsiVBh5UQjN8Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="17404448"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:13:42 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
Cc: ryszard.knop@intel.com, Nathan Chancellor <nathan@kernel.org>, Nicolas
 Schier <nsc@kernel.org>, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH 2/3] drm/xe: remove local Makefile header test
In-Reply-To: <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <cover.1797275828.git.jani.nikula@intel.com>
 <f25563cff43df76e323651127e347a23e3bc68ac.1797275828.git.jani.nikula@intel.com>
Date: Tue, 15 Dec 2026 01:13:39 +0200
Message-ID: <6ad15ed7ea37bfb7225ddd43dfe41b9b9021e0b5@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Jani Nikula <jani.nikula@intel.com> wrote:
> -uses_generated_oob := $(addprefix $(obj)/, $(xe-y))
> -$(uses_generated_oob): $(obj)/generated/xe_wa_oob.h $(obj)/generated/xe_device_wa_oob.h

D'oh! This was never supposed to be part of the patch.

-- 
Jani Nikula, Intel
