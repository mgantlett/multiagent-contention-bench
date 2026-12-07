# go-chi-01-router-middleware-contract: Router metadata context, route tag middleware, and manifest JSON contract

Repository: `https://github.com/go-chi/chi.git` @ `a13852e080eae0ce6855d94aaab2a3e0ce92f23b`

## Wave 1
- **W1-A (core-refactor)**: Add string metadata methods SetMeta(key, val string) and GetMeta(key string) (string, bool) on chi.Context in context.go, cleared in Reset() and deep-copied in Clone(). Targets: `context.go`.
- **W1-B (feature)**: Add middleware/route_tag.go exporting const RouteTagHeader = "X-Chi-Route-Tag", RouteTagFromContext(ctx context.Context) string, and WithRouteTag(tag string) func(http.Handler) http.Handler. Targets: `middleware/route_tag.go`.
- **W1-C (contract)**: Add manifest.go exporting RouteSpec{Method string, Pattern string, Tags []string} (json tags method, pattern, tags,omitempty), WalkManifest(r Routes) ([]RouteSpec, error), and MarshalManifest(r Routes) ([]byte, error). Targets: `manifest.go`.

## Wave 2
- **W2-A (bugfix)**: Add context_preserve.go exporting (x *Context) SnapshotMeta() map[string]string and (x *Context) RestoreMeta(saved map[string]string) restoring missing keys without overwriting child keys. Targets: `context_preserve.go`.
- **W2-B (extension)**: Add middleware/route_tag_mode.go exporting const RouteTagModeHeader = "X-Chi-Route-Tag-Mode" and WithRouteTagMode(tag, mode string) supporting "append" (comma-joined) and "override", updating both RouteTagHeader and chi.RouteContext(r.Context()).SetMeta("route_tag", ...). Targets: `middleware/route_tag_mode.go`.
- **W2-C (contract-v2)**: Extend RouteSpec in manifest.go with MiddlewareCount int (json:"middleware_count") populated from Walk middleware count and InheritedTags []string (json:"inherited_tags,omitempty"), preserving Wave-1 fields. Targets: `manifest.go`.
