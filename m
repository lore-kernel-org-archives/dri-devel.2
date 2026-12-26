Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB39606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRF/ON+g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7886C10EA4E;
	Sun, 27 Dec 2026 17:19:53 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D14A610E85D
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 20:36:24 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-954596b8e8cso465777985a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 12:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798317384; x=1798922184; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EnHZBsdvkFr12aOhw0Qpv3HSFkBlhBCC88g9h+eTrb8=;
 b=HRF/ON+gp1t7cP9UeTqD1zE2TFiZYOskiYDpO+YC1jhrf91eqvld4jchs3DFpLFox2
 8ptC0KOgVhiBkWbJtN7QUsjBT/ziTbB/qh1PqmLPVqz7dk+XWe5FQpL/AZMzIq/giJvN
 StnAbe6yI4qDQL6fy/9B39bLGNlHg3t4G8ofdBhrlwqpExbKxTOR9QITi1eVinoAQQ5L
 JnzmiSJQm28KaqbQfoF+wkL4dwT/YAMD4bChg+yNLisFuU3UM+DMs/y3lY97AxzVjHFD
 jp2yglFDggq7HCvo+knkTHcumMfiCqze3RaEqfGy6rIPzh4/7aGiWmIKhi4QZTH4kn3i
 xV2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798317384; x=1798922184;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EnHZBsdvkFr12aOhw0Qpv3HSFkBlhBCC88g9h+eTrb8=;
 b=rI8XJ9qd525d2mKuPJ9yqB4WS/8orHmiex7ZbtMlyuxIlPgoN/hS+bWZPrHQ2yiFAk
 ABrB5iI0yQ54/iR44t/0QHlzPmBjD5/rzSA+Ly1vx03S3uY9t13manlNzLBztXfAMLWB
 b/NBK91BWKhQ7YhXaZBFpPOSNToLMoKxBO3iq3uU4Se7CELC/xXqXGcRPczx6upnBC/M
 HAXrWk1L9k1q/peFHkEhNyuhrfuD5JJUWJc/eCKtpaAenPPImnHDfUQ7bfivK2NvCo3b
 Eay4u3Y4SYipdfhWQ1gFcVoyNNWeYY5RvZRJxqwQU+OeGSihgP8/Ovto5T7A8vZVPE5S
 EGag==
X-Forwarded-Encrypted: i=1;
 AL+hErGnB/qWxA8geduJIv5WXw7R7Jn7L4vUpBvnROWm4G8DpYtTcZkHhRPvgpinAjxgbZNEYZds9uweoYw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTrIUvfEz6d1i4Tp6CYhHz1zZjdLrEDV/VqC8CYWXoK4g6SX6j
 2LLUuKyEOI47wMzUWy0JyWzSjcQyJHotwDw3mMSTCLd/bJF5dGyjeQeu
X-Gm-Gg: AZFdTZeR+5cqy4TuSUKJF4BMnFEgwfJXSR9cnhu/ZpBODogL3KVFFvVQSBUcOcFJ19h
 hyNFaibozgu0GErq40vKq8HiPYiXTfMm/YCTwtWT+YXsr6DHPKe/Imoet7HXsM8jNQEP6tZoXNS
 d6SwwdVsMgczT3ViZ+jp0d1yeewWjCkzKTaTmpLzg40kJkCxUOpEpom6j2FU7eYA0djfA1TP55f
 fwj3Z1dqT7PEqLfnwA1PsJ8VKL131s8Lr5de4eTD0bLU0zrvFjx2pe5DW7EktVmgFoXnzeyNNRu
 I+AqQPfIogWuI9ekZvJAkWvgtC253nTVCGSIxJ0Rq0DbugM7LkjjaCJ77H6rLV+TJVn2NIKWdyF
 fiMmnoYFhOyrwKN3+B6ELXcZBqj/c4xZxDnq8shx1I/w1q8bA2ZfPxPpgxFNUKEplpZjYGmMswS
 Na4+MSOdT3UrMT43RCfknJmUxVWk+3syvqsX4Xwz5FtENh3CFSSQr8jqO1xHJp1yFcxTDTlW/8M
 ZqG5LIzzDoUyhs3J8gaUeBQQzwR7DfSDqn0wyavZkdiGVYe6V0WQEJ6eUY7SLkY+5XZUBjptHzl
 sPfFA+jN47YwwY5wOTAqayA0GM75dy0qBQTUviMYsPNP6zCgWBokzK99N+aw6dh14aHgr6E=
X-Received: by 2002:a05:620a:a78d:b0:951:ff81:1d96 with SMTP id
 af79cd13be357-9562d089ecemr1892591985a.72.1798317383649; 
 Sat, 26 Dec 2026 12:36:23 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951e01ce79csm1816405085a.42.2026.12.26.12.36.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 12:36:23 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: airlied@gmail.com, simona@ffwll.ch, dakr@kernel.org, aliceryhl@google.com,
 ojeda@kernel.org
Cc: boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, tmgross@umich.edu,
 daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com,
 work@onurozkan.dev, lyude.paul@maintainer.cc, j@jananu.net,
 klarasmodin@gmail.com, ecourtney@nvidia.com, lina+kernel@asahilina.net,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH] rust: drm: gem: reject unaligned object sizes
Date: Sat, 26 Dec 2026 15:35:35 -0500
Message-ID: <20261226203535.2443017-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both gem::Object::new() and gem::shmem::Object::new() accept
arbitrary sizes and pass them to the C GEM initialization helpers.

These helpers eventually call drm_gem_private_object_init(), which
triggers a BUG_ON() if the size is not page-aligned.

Check the size before initializing the object and return EINVAL
if it is not page-aligned.

Fixes: c284d3e42338 ("rust: drm: gem: Add GEM object abstraction")
Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
 rust/kernel/drm/gem/mod.rs   | 6 ++++++
 rust/kernel/drm/gem/shmem.rs | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 85657a39e146..4ace2e556f33 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -305,7 +305,13 @@ extern "C" fn free_callback(obj: *mut bindings::drm_gem_object) {
 
 impl<T: DriverObject> Object<T> {
     /// Create a new GEM object.
+    ///
+    /// Returns `EINVAL` if `size` is not page-aligned.
     pub fn new(dev: &drm::Device<T::Driver>, size: usize, args: T::Args) -> Result<ARef<Self>> {
+        if !size.is_multiple_of(crate::page::PAGE_SIZE) {
+            return Err(EINVAL);
+        }
+
         let obj: Pin<KBox<Self>> = KBox::pin_init(
             try_pin_init!(Self {
                 obj: Opaque::new(bindings::drm_gem_object::default()),
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 24cb5343e0db..15e9bb9d6252 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -296,12 +296,18 @@ pub fn sg_table<'a>(
     /// Create a new shmem-backed DRM object of the given size.
     ///
     /// Additional config options can be specified using `config`.
+    ///
+    /// Returns `EINVAL` if `size` is not page-aligned.
     pub fn new(
         dev: &Device<T::Driver>,
         size: usize,
         config: ObjectConfig<'_, T>,
         args: T::Args,
     ) -> Result<ARef<Self>> {
+        if !size.is_multiple_of(crate::page::PAGE_SIZE) {
+            return Err(EINVAL);
+        }
+
         let new: Pin<KBox<Self>> = KBox::try_pin_init(
             try_pin_init!(Self {
                 obj <- Opaque::init_zeroed(),
-- 
2.47.3

