Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4486A606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Sx35f+SR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F189113986;
	Fri, 18 Dec 2026 18:28:34 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36443113984
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:28:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C51BA4E41A26;
 Fri, 18 Dec 2026 18:28:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 85A746044E;
 Fri, 18 Dec 2026 18:28:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7CA0E103C1945; Fri, 18 Dec 2026 19:28:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618504; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=o1ohNjLE4IhjndJ9KL6Nc0DYTSfRc9I1AIJZ62sgM4E=;
 b=Sx35f+SRAeVSInMS365tMnP1UQpFPdxKYFhxWhYlbLKNkjsnqMZTEtqvFNseQvqmWATs37
 U6dRMqLQJLb4HnRNVWUco1fpHe49TIt+bgTehOe1lZ20i+jxgzqEypaqRqI/GJqWbwku9Z
 oURTMLKcnx7ZVSTuSMqGomjCGjy9ToZrax3f9W0o/AwWStAVp5WTy1U4kirKDF+wlebAID
 YsJVxLZq1071uzXFNJJWfSKN/rErRsh7NVjSJbFi8Um03C23L/uP62S6aLlwhrvqWCt+32
 OI1fJfoTXUShEFt9lUQTs23G62V9cNdFBdIa4vfVsHbR83+53Gi2F7aul2XyiA==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Subject: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
Date: Fri, 18 Dec 2026 19:27:49 +0100
Message-Id: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIACZ7JWsC/23Ry04DIRgF4FeZsBaFf7h25XsYFzBAS5xLhXFS0
 8y7S6fWanDHITkfJ+GMsk/RZ7Rrzij5JeY4jSWohwZ1BzPuPY6uZAQEOCVU4uVtyNj0Pe6mMcQ
 9to50YAhVTARUWsfkQzxt4svrNSf//lHg+XqJrMm+tIchzrvGpQEPMXdPtwMe/WlGl+Yh5nlKn
 9u0hW7V7xWqWrFQTLCRUhDJudPgnu00zX0cH8tDm7bALwF0LUARrAditQ2UCV8L7V0AgFpoL4J
 h4Lo2WB1CLbCbIAj7T2BFcNZy8NqYwtQCvwsC6t9YeBEUZ8YQxYgGUQvyR6AURC3IIgClmnXOA
 BPqr7Cu6xcOUkcnNAIAAA==
X-Change-ID: 20251017-vkms-all-config-bd0c2a01846f
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito@redhat.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=11879;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=TNCrlUyEqj1MZYcs1Kr+eqxJ73xVqAEEWw5fajQLQ/0=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs15yCcOlG+axiAqKa/YkpK8jmft716Mj9VI
 aC3M+vJrZuJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOIliw//bLsuP9RVnax6xKpJW0SBjPM99iL1NsM
 YjgXER7GnwfXy+zb7rtxNGPQ3KzNfH5GfDPFtfJfeP/UPuzgqa6tcSV47B65w0PdFGE1OGPX7xo
 tXOGWclUWNmo65galpShheweuFUuJKYPWr7C0c5DUK+PUFQr+d6aZPLH73k0rwCC+VOE+9vWl1x
 EchBOhmLZeIsdXQBgqGc1gRj+b55R2B+6ABORpLTcVfk263+gqvg0Hs3qGMD+nvvnFkCKIhO920
 AnsVJIef3TSK3DKtfw3q0uuFdTuRcpaT7lLWK+6mu3Vw2tQKLogpyt3S/ZQiDJEe/OrEe5KEmeK
 gf2fs5sdEmJpWwGE5JecmUl32VUM+KZrIDNksN6kt5lF7EVO8jRMhd2KSp4J1dUp0iP4MdbpjGr
 Ubflyr3qaNtztYo0tuSEJtX4g4kGj1/BfPITSlkK83nIdEBvQ4Z3yq1iDrvcupiwdFlTqBIC0fS
 FuJQ11pdkZWW3AlxSG0kqs7usCdg3pspHxjRcBAcQUyxtNV2F31NmzHPdglTjK8RNZbcnoJ7Yuw
 OrhPiYbdlvrdaCh6MY4n4dDNrVjckueV2DIAnqc7eY4Ytc4aO1Vd1OxENVFKFNg9mOZFZ0IbKXb
 eQMoTDFQTy/yQH/vt3fja1KTqboNsecvjNLRqcx8eCJQv5IjVE4w=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Given its size, the next iteration will split this series into smaller,
easier-to-review parts.

This iteration adds a series of configfs fixes. Two or three weeks of
locking, RCU, mutex and refcounting work later, I am no longer sure the
current approach is the simplest one and I am questioning my sanity.

I know that the series is not ready for application (I already found
issues), but I would like to have an external point of view about the
issues and the way I am (trying) to solve them.

For context: current upstream vkms+configfs has a few race conditions that
may lead to crashes/deadlocks, my previous attempt tried to solve them, but
Sashiko found many more issues.

For reference, I have a bunch of igt tests at [1] (LLM generated with a
prompt "this may be an issue, write a reproducer"; the code is
probably badly written and only useful for my debugging).

Can someone take a look and tell me if there could be an easier solution?

[1]:https://github.com/Fomys/igt

Thanks a lot,
Louis Chauvet

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
Changes in v8:
- Rebased onto a newer drm-misc-next
- Locking rework: the lock now lives in vkms_config and is shared by all
  configuration users (configfs store/rmdir, debugfs dump, DRM paths); in
  v7 only the config dump took it
- Add dev_lock to serialize vkms_create()/vkms_destroy() against races via
  the configfs enabled attribute
- Protect the configuration lists under RCU
  (list_add_tail_rcu/list_del_rcu, kfree_rcu), fixing use-after-free
  between configfs callbacks and debugfs readers (Fixes: 64229b846a7e)
- Refcounting: connectors now pin their parent vkms_config (get/put) and
  vkms_config is freed with kfree_rcu()
- EDID: the blob is now a refcounted object (vkms_config_edid_get()/put())
  instead of an RCU-protected raw pointer plus length
- Hotplug: fire the connector hotplug outside the configuration lock, and
  report disconnected in detect() for unregistered connectors
- Validate supported colorspaces per connector type using the newly exposed
  DRM_MODE_HDMI_COLORSPACES/DRM_MODE_DP_COLORSPACES masks
- Config validation: only enabled connectors are required to have at least
  one possible encoder
- KUnit tests: run config validation inside RCU read-side sections
  (scoped_guard(rcu)); lifecycle test drops the static-drmm-release case
  and trims .kunitconfig (no more
  KASAN_INLINE/KASAN_VMALLOC/KUNIT_ALL_TESTS=n)
- ABI documentation: drop the standalone documentation commit, its content
  is now folded into the attribute patches (final content identical to v7)
- Dropped patches: plane-type-name helper and plane type display,
  config->dev reset on creation failure (still done, now under dev_lock),
  plane-config error handling, plane_release simplification
- New helpers: list_count_nodes() and vkms_config_get_num_crtcs() now take
  const pointers
- Link to v7: https://patch.msgid.link/20261126-vkms-all-config-v7-0-21194cda2468@bootlin.com

Changes in v7:
- add refcount on vkms_config/vkms_config_connector
- fix issues reported by Oarora
- rebased on drm-misc-next

Changes in v6:
- disable cfi check for show_bitfield
- Rebased on drm-misc-next
- The ABI documentation is now distributed: each patch introducing an
  attribute adds its own documentation section
- vkms_config and vkms_config_connector are now reference counted,
  fixing use-after-free and races when destroying connectors
- Lock the config dump against concurrent configfs changes
- Add a KUnit test for the device lifecycle
- Link to v5: https://lore.kernel.org/r/20260627-vkms-all-config-v5-0-854aa0840926@bootlin.com

Changes in v5:
- Fixed missing property creation for PATH
- Use the folder name instead of a new attribute for plane
- Rebased on drm-misc-next
- Link to v4: https://patch.msgid.link/20260422-vkms-all-config-v4-0-dbb52e9aadc3@bootlin.com

Changes in v4:
- Introduced a way to change the PATH property
- Reordered drm-only patches to the front of the series.
- Fixed a bug when dynamic connector are allocated/freed (drmm instead of
  kzalloc)
- Properly handle errors in vkms_connector_init
- Only parse formats one by one (no more complex algorithm, you will have
  to write multiple times for multiple formats)
- Use sysfs_emit instead of sprintf
- Fix rotate property default value
- Link to v3: https://lore.kernel.org/r/20251222-vkms-all-config-v3-0-ba42dc3fb9ff@bootlin.com

Changes in v3:
- Added Documentation/ABI (Thomas Petazzoni)
- PATCH 2: Clarify return value
- PATCH 6,7: Avoid passing null to printf
- PATCH 7: Restrict plane name to A-Za-z0-9
- PATCH 12: Fix missing s
- PATCH 13: Add macro to avoid repetition, fix missing s, make code
  consistent, remove wrong comment, properly check bit values
- PATCH 15: Fix missing s
- PATCH 16: Fix missing s, make code consistent, remove wrong comments,
  properly check value and fix default_color_range value
- PATCH 17: Create function to reduce code complexity, fix missing s
- PATCH 18: Fix parsing, rename data, reject strings > 4 chars
- PATCH 20: Remove duplicated lines, fix test comments simplify conditions,
  remove useless documentation,
- PATCH 21: {Min,Max}imal -> {Min,Max}imum, simplify commit log
- PATCH 25: Fix wrong comment
- PATCH 26: Rename type to colorspaces
- PATCH 27: Improve comment, avoid useless iterations
- PATCH 28: Fix typo in commit log
- PATCH 29: Fix typo in commit log
- PATCH 30: Remove useless include and move it to proper commit
- PATCH 32: Clarify documentation
- PATCH 33: Simplify code and use better variable names
- PATCH *: Fix EINVAL/EBUSY
- Link to v2: https://lore.kernel.org/r/20251029-vkms-all-config-v2-0-be20b9bf146e@bootlin.com

Changes in v2:
- PATCH 1: reorder includes (José)
- PATCH 2: use name property instead of folder name (José)
- PATCH 3: Fix default rotations (José)
- PATCH 3,5,7,12: Add tests and extract validation for planes (José)
- PATCH 3,5: Do not create color range/encoding properties if not set
- PATCH 5,6,7,8: Set plural form for vkms_config_plane fields (José)
- PATCH 4,6,8,13: Remove checking for default in supported (José)
- PATCH 9: Add break in vkms_config_plane_add_format (José)
- PATCH 12: fix zpos_enabled typo (José)
- PATCH 13: fix documentation (José)
- Add debug display (José)
- PATCH 20: use drmm_kzalloc instead of kzalloc (José)
- PATCH 22: simplify the code (José)
- Link to v1: https://lore.kernel.org/r/20251018-vkms-all-config-v1-0-a7760755d92d@bootlin.com

To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Louis Chauvet <louis.chauvet@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>
To: Melissa Wen <melissa.srw@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>
To: Shuah Khan <skhan@linuxfoundation.org>
To: Miguel Ojeda <ojeda@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>
To: Nick Desaulniers <nick.desaulniers+lkml@gmail.com>
To: Bill Wendling <morbo@google.com>
To: Justin Stitt <justinstitt@google.com>
Cc: thomas.petazzoni@bootlin.com
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-doc@vger.kernel.org
Cc: llvm@lists.linux.dev

---
Louis Chauvet (42):
      drm/vkms: Move lock to vkms_config
      drm/vkms: Add dev_lock to protect creation/deletion of vkms devices
      drm/vkms: Protect configurations lists under RCU
      drm/blend: Get a rotation name from its bitfield
      drm/tests: Add test cases for DRM rotation name
      drm/color-mgmt: Expose drm_get_color_encoding_name
      drm/color-mgmt: Expose drm_get_color_range_name
      drm/connector: Export drm_get_colorspace_name
      drm/atomic-state-helper: Properly load default value for rotation
      list: Pass const pointer to list_count_node
      drm/vkms: Use const pointer in vkms_config_get_num_crtcs
      drm/vkms: Reference-count vkms_config and vkms_config_connector
      drm/vkms: Add KUnit test for device lifecycle
      drm/vkms: Use enabled/disabled instead of 1/0 for debug
      drm/vkms: Introduce config for plane name
      drm/vkms: Use plane folder name as plane name
      drm/vkms: Introduce config for plane rotation
      drm/vkms: Introduce configfs for plane rotation
      drm/vkms: Introduce config for plane color encoding
      drm/vkms: Introduce configfs for plane color encoding
      drm/vkms: Introduce config for plane color range
      drm/vkms: Introduce configfs for plane color range
      drm/vkms: Introduce config for plane format
      drm/vkms: Introduce configfs for plane format
      drm/vkms: Properly render plane using their zpos
      drm/vkms: Introduce config for plane zpos property
      drm/vkms: Introduce configfs for plane zpos property
      drm/vkms: Introduce back pointer to connector
      drm/vkms: Introduce connector type
      drm/vkms: Introduce configfs for connector type
      drm/vkms: Rename vkms_connector_init to vkms_connector_init_static
      drm/connector: Expose DRM_MODE_*_COLORSPACES
      drm/vkms: Introduce config for connector supported colorspace
      drm/vkms: Introduce configfs for connector supported colorspace
      drm/vkms: Introduce config for connector EDID
      drm/vkms: Introduce configfs for connector EDID
      drm/vkms: Store the enabled/disabled status for connector
      drm/connector: Add a way to detach encoders
      drm/vkms: Allow to hot-add connectors
      drm/vkms: Introduce configfs for dynamic connector creation
      drm/vkms: Add connector parent configuration in vkms_config
      drm/vkms: Add ConfigFS interface for connector parent and port_id

 .clang-format                                    |    2 +
 Documentation/ABI/testing/configfs-vkms          |  212 ++-
 Documentation/gpu/vkms.rst                       |   54 +-
 drivers/gpu/drm/drm_atomic_state_helper.c        |    6 +
 drivers/gpu/drm/drm_color_mgmt.c                 |    4 +-
 drivers/gpu/drm/drm_connector.c                  |   75 +-
 drivers/gpu/drm/drm_crtc_internal.h              |    6 -
 drivers/gpu/drm/tests/Makefile                   |    1 +
 drivers/gpu/drm/tests/drm_rotation_test.c        |   76 +
 drivers/gpu/drm/vkms/tests/Makefile              |    3 +-
 drivers/gpu/drm/vkms/tests/vkms_config_test.c    | 1094 ++++++++++++---
 drivers/gpu/drm/vkms/tests/vkms_lifecycle_test.c |  264 ++++
 drivers/gpu/drm/vkms/vkms_composer.c             |   15 +-
 drivers/gpu/drm/vkms/vkms_config.c               |  791 ++++++++++-
 drivers/gpu/drm/vkms/vkms_config.h               |  769 +++++++++-
 drivers/gpu/drm/vkms/vkms_configfs.c             | 1621 ++++++++++++++++++----
 drivers/gpu/drm/vkms/vkms_connector.c            |  368 ++++-
 drivers/gpu/drm/vkms/vkms_connector.h            |  128 +-
 drivers/gpu/drm/vkms/vkms_crtc.c                 |   16 +-
 drivers/gpu/drm/vkms/vkms_drv.c                  |  100 +-
 drivers/gpu/drm/vkms/vkms_drv.h                  |   28 +
 drivers/gpu/drm/vkms/vkms_output.c               |  209 ++-
 drivers/gpu/drm/vkms/vkms_plane.c                |   88 +-
 include/drm/drm_blend.h                          |   34 +
 include/drm/drm_color_mgmt.h                     |    3 +
 include/drm/drm_connector.h                      |   40 +
 include/linux/list.h                             |    2 +-
 27 files changed, 5348 insertions(+), 661 deletions(-)
---
base-commit: 078561e859fc2ad49dd792a5e8a96606664dd236
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20251017-vkms-all-config-bd0c2a01846f

Best regards,
--  
Louis Chauvet <louis.chauvet@bootlin.com>

