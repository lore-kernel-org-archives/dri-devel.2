Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56085606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CC+GC35i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C17D110F0DB;
	Fri, 18 Dec 2026 10:27:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4592F10E540;
 Fri, 18 Dec 2026 10:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797589644; x=1829125644;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=8H1zBcMToABF/wXIeNirdDk1pFHw3s5FNCOyOjvaxXY=;
 b=CC+GC35iljSd4YI5SKNg6Ug6wyfkGwKviRObzC+BfJHGcCyGu+PnxJZX
 J1MYqOZindlndhowkR0eN8NU1v7WFNThcQOs2s/Bg9pkDND0tM4uDJbHn
 YhKUhh6IvjfZN6Tq7UKtt+zYQRN5AzYa5q1ARYE67qtXE3kiSvkBl8yyl
 1mvqFzmsbvUh8f8FJtVKVefrPXv6+c2r2PMvR+XpIRdWyURer/YijUXuy
 43vxZMe4cggzLfE7wqNejhTzZPGLA/Z7s3t4R0GDBogm/n4A0cUYmxasM
 OoHLOh1h1wKClv1KQFYeW46zHpaw9IF1a634cQfnoi1LbLtfE7+LM64pv w==;
X-CSE-ConnectionGUID: dbP6FW+RTWaPLG4LYGroHA==
X-CSE-MsgGUID: 7Ne08T8XQseMVVjfcCRYgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6878656"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6878656"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:27:24 -0800
X-CSE-ConnectionGUID: ZqFWElyAQwWEcbPEbOPB6A==
X-CSE-MsgGUID: ohBtI1Y4QiKpSadZj5ClTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9488746"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.124])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:27:21 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Jef ibens <jef.ibens@telenet.be>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com,
 dri-devel@lists.freedesktop.org, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>
Subject: Re: [RFC] drm/i915/display: Allow per-connector HDMI SPD source
 identification
In-Reply-To: <35505CA9-C6DB-4DD5-8385-F1996F6E5677@telenet.be>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <2A9BF0F2-7CC5-4BA1-98FD-646FABB9F814@telenet.be>
 <35505CA9-C6DB-4DD5-8385-F1996F6E5677@telenet.be>
Date: Fri, 18 Dec 2026 12:27:18 +0200
Message-ID: <54ff52e7d90fbdfe43038177907c4946ef331222@intel.com>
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Jef ibens <jef.ibens@telenet.be> wrote:
> I would particularly appreciate feedback on whether the maintainers would be open to an upstream solution that:
>
> Preserves the existing PC identification by default.
> Allows an explicit opt-in to UNKNOWN identification.
> Supports configuration before the first HDMI activation at boot.
> Leaves AVI content-type signalling and all other HDMI metadata unchanged.
> The submitted one-line change is intended only as a reproducer. I am primarily seeking feedback on the preferred upstream approach before pursuing a complete implementation.

There are a number of factors here.

I think any configuration of this should be a DRM subsystem wide
interface, not driver specific. It should be bolted to the generic code,
so it can be made to work with any driver.

The configuration should not be, say, a module parameter. You should be
able to have two displays with different identification.

Preserving the state across boots is something the kernel alone can't
handle. (Unless the option is provided through a module parameter, which
I've already said shouldn't be done.) Which means the kernel should
provide the mechanism, and userspace should provide the policy.

"Configuration before the first HDMI activation at boot" is
interesting. It's a pre-existing problem to provide/change options for a
driver during module probe or device bind. Module parameters can handle
this driver wide, but it's not device nor connector specific. They can
also be cumbersome for users to change. Feels like there should be a
mechanism for userspace to provide configuration like this during
probe/bind after the connector shows up but before there's a modeset.

What if the BIOS/GOP or whatever pre-os already enabled the output with
whatever infoframes? Does it require a full modeset to change the
identification? What happens if the identification is changed sometime
after boot? If that is possible, it would be the easiest, and dodge all
the cumbersome parts about "before the first HDMI activation". Mind you,
it still requires both kernel and userspace changes.

Cc drm-misc maintainers for input.


BR,
Jani.



-- 
Jani Nikula, Intel
