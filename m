Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61A2606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WAKMi7IN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44C401123CA;
	Wed, 16 Dec 2026 00:03:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FA0510E35B;
 Wed, 16 Dec 2026 00:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797379383; x=1828915383;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=nADsbeKDBGeUUs+kvKSrn10HY5Nzdz8JbtHFWRi29jg=;
 b=WAKMi7INBkBbX25JwTqJOuJjjeZfAdZVds6yNmw3c2Pm0g9waukH/XLE
 8pi70NcQJCedKHLi80+nVI3/R9lx471p0DoJeNG7n9ChUnivRSAJ6EqOx
 Rsv8AR4/VjJl219c9qer8puv4t4DKytP97B+fk1Njs4iJUtIj9E2A++AH
 uOM/t3btm3U+wg15tdzAODaT1OFwbDfIf8oTNNyDvU8i4M9/OkKidDWhJ
 2U900iGw2xoZsSNrK76Rnqn7YfXWVL9MYNMbuA6lX1KI9PnMtwxjjRBZB
 eQYlIUGIw0fQ4kb4p+djvMSSwcH9gQda7GWmhNvi7s9FsT3wNjtY8gFkP g==;
X-CSE-ConnectionGUID: 3biAQKQdSgW7vWYb6VL59w==
X-CSE-MsgGUID: cPZA+1w3QSWDtG7uyTdW1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6424889"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6424889"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 16:03:02 -0800
X-CSE-ConnectionGUID: 691YrbTdQ1iwst8INoHDlQ==
X-CSE-MsgGUID: 51feQ7IWR72Ra0Je8KpAFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="16963258"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.187])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 16:02:59 -0800
Date: Wed, 16 Dec 2026 02:02:55 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayHVL1xZ4MGd1wvF@intel.com>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayFwANyYfKsZjL6X@houat>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:54:15PM +0100, Maxime Ripard wrote:
> On Tue, Dec 15, 2026 at 12:09:50PM +0100, André Jerleke via B4 Relay wrote:
> > From: André Jerleke <andre@nadox.se>
> > 
> > If "max bpc" changes, connectors_changed gets set, and that always
> > causes a full modeset. i915 and amdgpu compare the old and the new state
> > and skip modesets that aren't needed, but they only clear mode_changed,
> > so it doesn't help in this case.
> 
> Then it might be what we need to fix.

connectors_changed really was added just to differentiate routing
changes from other updates. The naming wasn't great though which
probably has lead to people misusing it for other things as well.

The idea was that connectors_changed only gets flagged for things that
really need a full modeset, while mode_changed (another bad name given
how it gets used these days) gets flagged for things that nominally
require a full modeset, but the driver may be able to optimize away.

Having two flags that basically do the same thing doesn't make much
real sense. So I'm thinking the cleanest thing would be to rename
connectors_changed to routing_changed and only set it for routing
changes in the core/helpers. Or if people want to keep some kind of
"some state changed on the connectors" flag for whatever reason
then just add a separate routing_changed flag.

Also I don't think drm_atomic_helper_check_modeset() should even
be checking these properties itself, but rather it should leave
them to the connector's .atomic_check() to figure out (just
like we do for all other properties).

link_status perhaps should stay in drm_atomic_helper_check_modeset()
since the way to fix a bad link is to do a full modeset, so all
drivers will need to handle it in the same way.

> 
> > KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
> > of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, so
> > the output stays the same. Still, the panel turns off for about a
> > second, right before the login screen shows up.
> > 
> > Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
> > already does if the output bpc changes.
> 
> That's not the same thing though. max_bpc is the upper limit userspace
> sets. output_bpc is the actual value used.
> 
> As far as I'm concerned, the connector did change but the mode didn't
> necessarily. So it's not really where it should be fixed imo, if it even
> needs to be fixed.
> 
> Maxime

-- 
Ville Syrjälä
Intel
