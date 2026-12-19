Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17AD606A331
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 02:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y7lxetVG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2537F10E054;
	Sat, 19 Dec 2026 02:59:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FDD510E054
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 02:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797649161; x=1829185161;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=rwZRnfEoi6IkuJSeaY/nx6kHSxmwdoBUiDIPKaB2t0s=;
 b=Y7lxetVGaGOAv3pVpN5YCH95ShesO7BoRkXTY9Q0zkafjEMk9uzZ1mRY
 Z4VzH69VuTLcZkVa2bzlnFkL9aeJOVMRQ59fuUmsROlk/Gsz2SRteNYAz
 T7MK4PugfRXnLerKu9MfHk6AJvRFfg5Ez4MfDxdzUc62MAwH++4j2czro
 eryEQZvGvnma4H+6Lskr9Nma+knI+lVzNwXa/xEgqh6zabCGLe68b5PXk
 ml4wogmkBCjMvu56iTEyIR16Cs1RTzPxZLbD9QJLFoFaAv9dinAK1WzQI
 UmhY0G9CrDIxZClv2SLRwGl/P84ScjSdQ4Gvdx5eL5nrGRMBaSMTov0HG A==;
X-CSE-ConnectionGUID: jD7Q39OmSsyLCMR67zoCzQ==
X-CSE-MsgGUID: A6u4yXqZTB26JUImFDix4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6832884"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6832884"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 18:59:21 -0800
X-CSE-ConnectionGUID: ILdxz4T6RP+A973sAgyogg==
X-CSE-MsgGUID: K3sCxlDqQU+xUlL02o9f0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18311083"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993)
 ([10.211.93.152])
 by orviesa007.jf.intel.com with ESMTP; 18 Dec 2026 18:59:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
 (envelope-from <lkp@intel.com>) id 1xekfA-000000004p7-3HBY;
 Sat, 19 Dec 2026 02:59:12 +0000
Date: Sat, 19 Dec 2026 03:58:30 +0100
From: kernel test robot <lkp@intel.com>
To: Albert Esteve <aesteve@redhat.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Igor Korotin <igor.korotin@linux.dev>
Cc: oe-kbuild-all@lists.linux.dev, rust-for-linux@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, Albert Esteve <aesteve@redhat.com>,
 mripard@kernel.org, luca.ceresoli@bootlin.com
Subject: Re: [PATCH 1/7] rust: of: add Node type
Message-ID: <20261219035136.u0HmtsJ7-lkp@intel.com>
References: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Albert,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d74658b96e25068f71203c4be3d2c2c827f8b10c]

url:    https://github.com/intel-lab-lkp/linux/commits/Albert-Esteve/rust-of-add-Node-type/20261216-094419
base:   d74658b96e25068f71203c4be3d2c2c827f8b10c
patch link:    https://lore.kernel.org/r/20261216-drm_bridge_bindings-v1-1-6d6239c260c0%40redhat.com
patch subject: [PATCH 1/7] rust: of: add Node type
config: x86_64-rhel-9.4-rust (https://download.01.org/0day-ci/archive/20261219/20261219035136.u0HmtsJ7-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219035136.u0HmtsJ7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219035136.u0HmtsJ7-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> warning: `as` casting between raw pointers while changing only its constness
   --> rust/kernel/of.rs:84:9
   |
   84 |         self.0.get() as _
   |         ^^^^^^^^^^^^^^^^^ help: try `pointer::cast_const`, a safer alternative: `self.0.get().cast_const()`
   |
   = help: for further information visit https://rust-lang.github.io/rust-clippy/rust-1.96.0/index.html#ptr_cast_constness
   = note: requested on the command line with `-W clippy::ptr-cast-constness`

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
