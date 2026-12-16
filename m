Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA71606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V+qZsY+L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 314F1112AD7;
	Wed, 16 Dec 2026 16:43:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BEBD112AD7;
 Wed, 16 Dec 2026 16:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797439405; x=1828975405;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=9E4qSezS6WZHQMIEJCabXEUv36Gkbt2ULS1CCUnUb44=;
 b=V+qZsY+LgPro2ynGzxavcdq3h/cQgy8i3YIzzknY1NcC9VbDmha6THt3
 pZgNdHoThcclhx7K1uhqTTpQOe4sD8yCDXjFfBvEnNugmcnxNg8GYnhEp
 Wym7gEawRSohk0TFeUXOdj53b1v6BcDxFF9U0Ec07OAxIwl86usAwMoPP
 D9MR/r8VKQ9kL8hxGvkoArqEcqTQqKJ5HfGg7XmkWzpzkWAX4CfGySezG
 9dKJ1tqL/GyWI8qtIR9iJ5IHFsL68zQiSnisLIy8pZ1IKRgGj+cTJXzbz
 P7VH0nPNR0co56vQXITOvUkwVFCy0HbHdkC8qrLXN3tm8VD+9icLtfRnM w==;
X-CSE-ConnectionGUID: qln0o6vLR7y6cv0a7kBUxg==
X-CSE-MsgGUID: NypA+SeGQIuo0LQN0RPBEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6606014"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6606014"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:43:24 -0800
X-CSE-ConnectionGUID: hkLRJwvaQt+mVcCgCR/r/w==
X-CSE-MsgGUID: bxodpf/ZT66zYl1xVmUqew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17459878"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.111])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:43:22 -0800
Date: Wed, 16 Dec 2026 18:43:17 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayK_pf49ZzVReSV2@intel.com>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <ayHVL1xZ4MGd1wvF@intel.com>
 <ayKTmVsDMMVlN7VK@houat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayKTmVsDMMVlN7VK@houat>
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:37:38PM +0100, Maxime Ripard wrote:
> On Wed, Dec 16, 2026 at 02:02:55AM +0200, Ville Syrjälä wrote:
> > On Tue, Dec 15, 2026 at 05:54:15PM +0100, Maxime Ripard wrote:
> > > On Tue, Dec 15, 2026 at 12:09:50PM +0100, André Jerleke via B4 Relay wrote:
> > > > From: André Jerleke <andre@nadox.se>
> > > > 
> > > > If "max bpc" changes, connectors_changed gets set, and that always
> > > > causes a full modeset. i915 and amdgpu compare the old and the new state
> > > > and skip modesets that aren't needed, but they only clear mode_changed,
> > > > so it doesn't help in this case.
> > > 
> > > Then it might be what we need to fix.
> > 
> > connectors_changed really was added just to differentiate routing
> > changes from other updates. The naming wasn't great though which
> > probably has lead to people misusing it for other things as well.
> > 
> > The idea was that connectors_changed only gets flagged for things that
> > really need a full modeset, while mode_changed (another bad name given
> > how it gets used these days) gets flagged for things that nominally
> > require a full modeset, but the driver may be able to optimize away.
> > 
> > Having two flags that basically do the same thing doesn't make much
> > real sense. So I'm thinking the cleanest thing would be to rename
> > connectors_changed to routing_changed and only set it for routing
> > changes in the core/helpers.
> 
> I definitely agree we need to rename that flag then, because it really
> wasn't clear to me up until your message :)
> 
> > Or if people want to keep some kind of "some state changed on the
> > connectors" flag for whatever reason then just add a separate
> > routing_changed flag.
> > 
> > Also I don't think drm_atomic_helper_check_modeset() should even
> > be checking these properties itself, but rather it should leave
> > them to the connector's .atomic_check() to figure out (just
> > like we do for all other properties).
> 
> I'm not really sure we need to push it to the drivers either. We have
> plenty of drivers and the majority will screw it up given the chance. I
> don't dispute removing it from _check_modeset() though if you feel it's
> necessary, but we'll need another helper that most drivers will use
> without thinking about it.

Yeah, helpers are good. Midlayers not so much.

-- 
Ville Syrjälä
Intel
