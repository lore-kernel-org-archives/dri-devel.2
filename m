Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA14606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcfK4bXW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5664310E678;
	Fri, 18 Dec 2026 13:53:49 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DEBA10E678
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:53:43 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso12976905e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797602021; x=1798206821; darn=lists.freedesktop.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :message-id:subject:cc:to:from:date:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
 b=xcfK4bXWOx+Tv/dlWvvsByV1V9rnHQJ9mhgRB/aq3axiJtsualwMJjiDqsDJITLn1M
 ZU4S1495MnxfRKper3O5QkRkRhuHk7dRHwTGRN51vFfMxJZu3Vxg9L4vG3eJLiH4/+DI
 DatiQEsuanyMvtixfBO2mCYrrcY6hEMWsPa6keRHm7Qlpyv0fmIKU4OEs1OlxOQxaXOM
 oSP522xut0hLtMpg7H5tPI0hBpigT9Pvuu9VbJ8S1El/pIMq0RnJLz40fs8hg35dzn5s
 iOXBSg1hPnWCJDz/3lx6TW5g08N+tXWaX0kwk9Jo++wSV7hf5Y44xG9jkRx3F1NefGcC
 3Nyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602021; x=1798206821;
 h=in-reply-to:content-disposition:content-type:mime-version
 :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
 b=DclKMKPiLiIpNXe1goa/FqZRl7Ab12qTBiws07D8eDrdOvX+6r0sMM/63c1hRdjouc
 BV4drSVcWON1T97UnFaMyzeq53CsZJoEraQ78c4/VcvZUb60M35oV7fm+HWbuRQPNUz1
 1OpSJVRZ6G5jzHfi4WyNGO2j5gYQV5lZq8ch1kI9tpdBtgejZSFmvR3NOXeNuwC0gFXz
 vTS1ay2ffyzCef1VkTVrFmlGaMiZALwHDZVuVIwVP3VLeFzpJk17BljrBHO92Sk/fcBM
 RQaYOel2fdkhNfERrI5POSvq+2EX6SjZd/a+c26FFZggA9Ho2o5e0OC4LYenI6qbibFX
 I/zg==
X-Forwarded-Encrypted: i=1;
 AL+hErHEX/3GD2jl1JaxGuy3nvarqKyueEMSvrn504Z7pESHu0DFYiZTuZIuS0X/UwUF6jGp2IItYaqU9qs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGlpjJXdG2kijgA0eT2xD9CGn8mDjWRuYcqorpJBMzgSzfPMvAQ
 FnP98ln/+ZLGmwSXsz9QtoXBRp65nYhQQV/SeQTYE/vtnRisUN+9hY+S
X-Gm-Gg: AZFdTZcMtJ2AZE04CmVBROBV9V/T+hlODuGxRYSaWS2cCHQUr7KBPdE3pQUCewKK99s
 0TVkGxpZ2Widev9v/PI1n8RYRVQUstBz/aqaqxesdkFykCx3kcb3XtGAWZOx/E9kUEl+AMzqXmD
 JEUIY63/LRBJ5g5y6hK8cl4v4R/ql7N8rbHTsk2hfZdoIh4exSoWI8feXARugbRsp5quOc+XJYW
 r6hP7Yhr6kCaqKNFUujOSDIg10hohUsUuaPw7F26FQSKmnaviYiZEgYax+ERoQsIH9w4CRGSwEK
 xj+S1CaEJP8mEJ1Y/So2hlM2WVi79VYwx10Xly2ObFg5RLQsbp1ILay0kqWFb7N4ofHNQ/P9XQ+
 iA8R4HYORimIaFSPCNuMZHlI9h7xiIpqEfOP7ieCPiJCeKK+MgDUQgUWxS9HdCE3NsAqzqMysAT
 HUVqF9WIipMNr9e/8eoQcjCZ0zkjOrkJLVqbsTCjoPPNUE7ccRdAqD+9zw66zXzLSaT8Qhxa5a4
 V7g+mmG0Xeusrp71igSJHXsgD13yJJpk4JBXEqMbFkPcZu7dr8UAO9jRIoGZPOetEK/ql3BIzMx
 hv+OWLy5Ouzsoql600lgK25lBJIim/P0sM5FusVkvESY9EkEOlcx9242obUkdAac0MLNBMpa1Kx
 jI3S1WFeQhG2eazLJvItgoOJ3BPSxBH7CQWBsKmj5/1lJYCqZkVY1HTcDnIp59jY5BlMJd0Oz9P
 q/bU1MGbzDAxPIRw==
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id
 5b1f17b1804b1-4bd9e139c9amr102549555e9.33.1797602021241; 
 Fri, 18 Dec 2026 05:53:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm20089114f8f.8.2026.12.18.05.53.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:53:40 -0800 (PST)
Date: Fri, 18 Dec 2026 16:53:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev,
 Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 Dave Airlie <airlied@redhat.com>
Subject: Re: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
Message-ID: <20261218142141.agMDx3i9-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave,

kernel test robot noticed the following build warnings:

url:    https://github.com/intel-lab-lkp/linux/commits/Dave-Airlie-via-B4-Relay/drm-nouveau-fifo-add-nvkm_fifo_engine_sclass_get/20261215-161356
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261215-nouveau-no-wake-v1-4-f498cc90a688%40redhat.com
patch subject: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
config: arm64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218142141.agMDx3i9-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218142141.agMDx3i9-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/nouveau/nouveau_abi16.c:392 nouveau_abi16_ioctl_channel_alloc() warn: variable dereferenced before check 'abi16' (see line 386)
drivers/gpu/drm/nouveau/nouveau_exec.c:362 nouveau_exec_ioctl_exec() warn: variable dereferenced before check 'abi16' (see line 355)
drivers/gpu/drm/nouveau/nouveau_gem.c:772 nouveau_gem_ioctl_pushbuf() warn: variable dereferenced before check 'abi16' (see line 759)

vim +/abi16 +392 drivers/gpu/drm/nouveau/nouveau_abi16.c

2a259a3d84c440 Ben Skeggs       2012-05-08  380  int
2a259a3d84c440 Ben Skeggs       2012-05-08  381  nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
2a259a3d84c440 Ben Skeggs       2012-05-08  382  {
2a259a3d84c440 Ben Skeggs       2012-05-08  383  	struct drm_nouveau_channel_alloc *init = data;
ebb945a94bba2c Ben Skeggs       2012-07-20  384  	struct nouveau_drm *drm = nouveau_drm(dev);
09433f24e6e16e Ben Skeggs       2015-11-03  385  	struct nouveau_abi16 *abi16 = nouveau_abi16_get(file_priv);
20e35759c5c223 Dave Airlie      2026-12-15 @386  	struct nouveau_cli *cli = abi16->cli;
                                                                                  ^^^^^^^^^^^
Patch adds a dereference

ebb945a94bba2c Ben Skeggs       2012-07-20  387  	struct nouveau_abi16_chan *chan;
d075d99ef73bbe Ben Skeggs       2024-07-26  388  	struct nvif_device *device = &cli->device;
6de125383a5cce Ben Skeggs       2022-06-01  389  	u64 engine, runm;
2a259a3d84c440 Ben Skeggs       2012-05-08  390  	int ret;
2a259a3d84c440 Ben Skeggs       2012-05-08  391  
ebb945a94bba2c Ben Skeggs       2012-07-20 @392  	if (unlikely(!abi16))

The ancient code checked for NULL.

ebb945a94bba2c Ben Skeggs       2012-07-20  393  		return -ENOMEM;
bf7e438bcaff4b Marcin Slusarz   2012-11-11  394  
bf7e438bcaff4b Marcin Slusarz   2012-11-11  395  	if (!drm->channel)
bf7e438bcaff4b Marcin Slusarz   2012-11-11  396  		return nouveau_abi16_put(abi16, -ENODEV);
bf7e438bcaff4b Marcin Slusarz   2012-11-11  397  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

