Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C57C606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2Xk46cd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFB6210E176;
	Fri, 18 Dec 2026 22:03:55 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DB7C10E176
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 22:03:49 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38a18d15c4cso3811664eec.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797631429; x=1798236229; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9qfOvcZVYxUZG0TyIg0rjBoa7A+gnkQSZObyLHUme60=;
 b=r2Xk46cd09YVEZSPFv+xM6nDZazk32K5oZk/uBc4Iqi1ZJw1h3CgRoK0iNmmcXPW/q
 G0vngLLPajZ5LUJxpDu0StQBxnSHoXMxHOncXJJwSy/YWrva6afz64S79sJFeRYDTSGr
 W5tUsbFeN8xXt5pF1lnTpVrDhgyV6ksv/hev4krjOxlSca4X2xvdPhcK6JKYcSk0ohgK
 b+zIcpWuc97jcuFW4Bs3xEjvHVqxwEdANxK04LJ4Si2xvFuqAiD++2PQ72mBoAs27bL+
 5zQOUcrCA4fI4Liaab+92MTn9ByOjBuk3XRZkx/SuGi4TFSOa4xTxPFrPp0LX4BESNUL
 Eu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797631429; x=1798236229;
 h=content-transfer-encoding:content-type:subject:from:cc:to
 :content-language:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9qfOvcZVYxUZG0TyIg0rjBoa7A+gnkQSZObyLHUme60=;
 b=MhaqZn9qRWnBRz6toHCj9fM3NfaDXrEDb8DNSVncNffQC5JXr7AgOJOe4QPJmIYK1F
 rvczzMnnGy2fFQzQu1eJruUzcAS+8dLf4hWzKZNwvBjjYmKa0bqAlkOpcgdDYbT2UTbB
 41pkWUQtZthRych+FzklGPCJiX8dNuIC7vtD4vE93TWnJJ4mfEnOktibSQ4P0WlZoXfo
 /nUT1oeI+Va4f8iEFeDlr5DFyPe1lngXLoA/lzNlENM+wuURSO9XLZg/LncOzRPxKQn5
 7p9B8rGAAROVTqyBsGMFw4K+WTiIIS8S6zrFRI3TsKEFlTxFk/IMcE6KU6pVbKCse92B
 IvGg==
X-Forwarded-Encrypted: i=1;
 AL+hErGV1BKZ4S4RHGcdRI7b5I9aTivmkd0I7oHUqduMBJUNCOu+IGxMknYb8Kpl4EejWZfRhXSmMr67jHQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHTO0qqewmnhZOnot623DyCsWYZe/y3ZcrcSBzfnwbB6weZ0hAz
 LL7AFkXRoXqxDcYJCEq3tBO31yCNPKVv5pgbhjOgiiFEHH5tQQ/9MFBF
X-Gm-Gg: AZFdTZdUDlk4J+IdlpAOVDkcaoPq9pgK73HALjGOKqQBZv5rx1KPUQga2TPh+B+LNy6
 UUMzUAI75kDp04Gj7UotgTDqF+ybTFHm0mtgFvz7PqWyfTnfTE4Ta1BMfaYC4D3mp8GpZCFbgbM
 arYDdsy0eoDyLa+HBqdMdK0cV/K03EJ0c8OW8Rl3rJb0qrx68wtW0Z9VS4eGC6q8Qa6WydC5Jr7
 5d5Jg8su1Jdtv31BPH1j5LWaHBGuae2INA2VUeG1WKA3jNq5VhGMc/4ItQuk8vay3Lx9DoRFJN+
 ++0bQwsdaTMbj/gCq/fwqMJHapJsb7532/QaoMgrn5z0ujYjVD6aKEMvaL2kWiLUp7isE85/ami
 1gzutdoKebIY6pJ0RS72F/FMyKsnG58qxsVvbFup38FNix3b8E3dtzq2dnnlMH8brWOTi9onpO/
 kRLLO3E72bJCwjNoGe8XjIu9JrtAmzGynU90JhO4vaVkRH+nsD7YvdwhaFVmdGkIS7WipAmRGpx
 NF5slb4hCrn2wq11gXjvzWzT3AUDfO03rcl0l/w0pw+byiqzjvzj4E0dRlxSW/xU2nKOuff+bkL
 yUYgRQHj0V+GzYWKv23Hob5BBrnbx/t7kzBx+n/g6T762IWJbStgOgIyutjXxJ2uq5qV7ClqI1w
 KrErkEl1ZXCeFi189CGQDMgwNCDbR
X-Received: by 2002:a05:7301:2c84:b0:387:2fe5:907b with SMTP id
 5a478bee46e88-38a84d8d8b7mr3765857eec.21.1797631428525; 
 Fri, 18 Dec 2026 14:03:48 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8?
 ([2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f9dcesm31469776eec.12.2026.12.18.14.03.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 14:03:48 -0800 (PST)
Message-ID: <bd5b2be4-a96d-475b-a9b7-374f5c930647@gmail.com>
Date: Fri, 18 Dec 2026 15:03:47 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Louis Chauvet <louis.chauvet@bootlin.com>,
 Helen Koike <helen.fornazier@gmail.com>,
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: Melissa Wen <melissa.srw@gmail.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>, Aditya Tipre
 <tipreaditya@gmail.com>, Maxime Ripard <mripard@kernel.org>,
 dri-devel@lists.freedesktop.org
From: Sidharth Saha <ssaha2000@gmail.com>
Subject: drm/ci: vkms kms_writeback xfails come from the pinned IGT version
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

All six kms_writeback subtests are listed as expected failures for vkms
in drivers/gpu/drm/ci/xfails/vkms-none-fails.txt on drm-misc-next
(e46572d1a0d2):

  kms_writeback@writeback-check-output,Fail
  kms_writeback@writeback-check-output-XRGB2101010,Fail
  kms_writeback@writeback-fb-id,Fail
  kms_writeback@writeback-fb-id-XRGB2101010,Fail
  kms_writeback@writeback-invalid-parameters,Fail
  kms_writeback@writeback-pixel-formats,Fail

Five of these failures come from the IGT version CI pins, not from vkms.
IGT_VERSION in drivers/gpu/drm/ci/gitlab-ci.yml is 129d5b10baaa
("tests/msm/msm_mapping: Add wait for stall-on-fault to re-arm"). At
that version kms_writeback's setup, check_writeback_config(), creates
an XRGB2101010 framebuffer and asserts that this succeeded. vkms doesn't
support XRGB2101010, so ADDFB2 returns -EINVAL and every subtest fails
before it starts.

IGT fixed this in b2225ee9a9ae ("tests/kms_writeback: Fix kms_writeback
for VKMS"), which skips formats the primary plane doesn't support. That
commit landed after the pinned version and is in IGT v2.3 and later.

I ran kms_writeback on vkms with both IGT versions.

IGT 2.1-g129d5b10b (CI's pin), on a local 7.3.0-rc4-based kernel: all
six subtests FAIL with

  igt_fb-CRITICAL: Test assertion failure function igt_create_fb_with_bo_size, file ../lib/igt_fb.c:2136:
  igt_fb-CRITICAL: Failed assertion: (__kms_addfb(...)) == 0
  igt_fb-CRITICAL: Last errno: 22, Invalid argument
    #3 ../tests/kms_writeback.c:118

IGT 2.6-g45b7aef25, on the same kernel and on drm-misc-next
(b95aec41b479), with the same result on both:

  writeback-pixel-formats             SUCCESS
  writeback-invalid-parameters        SUCCESS
  writeback-fb-id                     SUCCESS
  writeback-fb-id-XRGB2101010         SKIP (XRGB2101010 unsupported)
  writeback-check-output              FAIL
  writeback-check-output-XRGB2101010  SKIP (XRGB2101010 unsupported)

writeback-check-output is a real vkms bug, not an IGT problem. It times
out waiting for the writeback out fence whenever writeback-fb-id ran
before it in the same IGT process: a writeback job's deferred cleanup
turns the composer off while the next job is still pending, so that job
is never composed. Reproducer, on a freshly loaded vkms:

  kms_writeback --run-subtest writeback-fb-id,writeback-check-output

Two series already on the list refcount composer_enabled (the "Writeback
support" item in the vkms.rst TODO), and both fix it:

  [PATCH v4 0/2] drm/vkms: give every composer user its own switch
  https://lore.kernel.org/dri-devel/20261119-composer-v4-0-5973fc9296ee@gmail.com/

  [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
  https://lore.kernel.org/dri-devel/20261129210542.53757-1-tipreaditya@gmail.com/

On drm-misc-next (e46572d1a0d2), stock vkms fails the reproducer 3/3,
and with either series it passes 3/3, and full kms_writeback passes all
four runnable subtests three times in one load. I posted the details
and a Tested-by on both threads. So that xfail should stay until one of
them lands, and can go with it.

So I think moving IGT_VERSION past b2225ee9a would let the other five
entries go. Is an IGT uprev already planned? I'm happy to send the xfail
update once it lands, but I can't run the full CI pipeline myself to
regenerate the expectations for the other drivers.

I used an AI assistant (Claude Code) to help investigate these failures
and write the test scripts; the test results above are from my own runs.

Thanks,
Sidharth Saha
